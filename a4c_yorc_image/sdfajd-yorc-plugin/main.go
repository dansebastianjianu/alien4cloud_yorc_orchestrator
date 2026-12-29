package main

import (
	"context"
	"fmt"
	"runtime/debug"
	"time"
	"github.com/ystia/yorc/v4/deployments"
	"github.com/ystia/yorc/v4/log"
	"github.com/ystia/yorc/v4/registry"
	"github.com/ystia/yorc/v4/config"
	"github.com/ystia/yorc/v4/events"
	"github.com/ystia/yorc/v4/locations"
	"github.com/ystia/yorc/v4/plugin"
	"github.com/ystia/yorc/v4/prov"
	_ "org.sdfajd/sdfadj-yorc-plugin/prov/ansible"
	"github.com/pkg/errors"
)

type myDelegateExecutor struct{}

func (d *myDelegateExecutor) ExecDelegate(ctx context.Context, cfg config.Configuration, taskID, deploymentID, nodeName, delegateOperation string) error {
	log.Printf("Hello from myDelegateExecutor")

	locationMgr, err := locations.GetManager(cfg)
	if err != nil {
		return err
	}

	props, err := locationMgr.GetLocationProperties("plugin", "locationType")
	if err != nil {
		for _, k := range props.Keys() {
			log.Printf("configuration key: %s", k)
		}
		log.Printf("Secret key: %q", props.GetStringOrDefault("test", "not found!"))
	}

	events.SimpleLogEntry(ctx,events.LogLevelINFO, deploymentID).RegisterAsString("Hello from myDelegateExecutor")
	return nil
}

type myOperationExecutor struct{}

func PanicHandler(args map[string]string)  {
	if r := recover();r != nil {
		log.Printf("sdfajd-yorc-plugin : PANIC : %s",r)
		s := string(debug.Stack())
		log.Printf("sdfajd-yorc-plugin : PANIC : %s",s)
		log.Printf("sdfajd-yorc-plugin : PANIC : %#v",args)
		log.Fatalf("sdfajd-yorc-plugin crash : %s %s %#v", r,s, args)
	}
}


func (d *myOperationExecutor) ExecAsyncOperation(ctx context.Context, conf config.Configuration, taskID, deploymentID, nodeName string, operation prov.Operation, stepName string) (*prov.Action, time.Duration, error) {
	return nil, 0, fmt.Errorf("asynchronous operations %v not yet supported by this sample", operation)
}


// func initStuff() {


// }


func getOperationExecutor(ctx context.Context, deploymentID, artifact string) (prov.OperationExecutor, error) {
	reg := registry.GetRegistry()

	exec, originalErr := reg.GetOperationExecutor(artifact)
	if originalErr == nil {
		return exec, nil
	}
	// Try to get an executor for artifact parent type but return the original error if we do not found any executors
	parentArt, err := deployments.GetParentType(ctx, deploymentID, artifact)
	if err != nil {
		return nil, err
	}
	if parentArt != "" {
		exec, err := getOperationExecutor(ctx, deploymentID, parentArt)
		if err == nil {
			return exec, nil
		}
	}
	return nil, originalErr
}


func (d *myOperationExecutor) ExecOperation(ctx context.Context, cfg config.Configuration, taskID, deploymentID, nodeName string, operation prov.Operation) error {
	defer PanicHandler(map[string]string{ "nodeName" : nodeName, "deploymentID" : deploymentID, "taskID" : taskID, "opertion" :operation.Name, })
	log.Printf("Hellol from myOperationExecutor")
		// voir yorc-source : tasks\workflow\worker.go@276:runCustomCommand <= bidon car il cherche un "executor" lol
	locationMgr, err := locations.GetManager(cfg)
	if err != nil {
		return err
	}

	props, err := locationMgr.GetLocationProperties("plugin", "locationType")
	if err != nil {
		for _, k := range props.Keys() {
			log.Printf("configuration key: %s", k)
		}
		log.Printf("Secret key: %q", props.GetStringOrDefault("test", "not found!"))
	}

	events.SimpleLogEntry(ctx,events.LogLevelINFO, deploymentID).RegisterAsString("Slantcha")

	exec, err := getOperationExecutor(ctx, deploymentID, operation.ImplementationArtifact)
	if err != nil {
		// err = setNodeStatus(ctx, t.taskID, t.targetID, nodeName, tosca.NodeStateError.String())
		if err != nil {
			log.Printf("Deployment id: %q, Task id: %q, Failed to set status for node %q: %+v", deploymentID,taskID, nodeName, err)
		}
		return errors.Wrapf(err, "Command TaskExecution failed for node %q", nodeName)
	}

	return exec.ExecOperation(ctx, cfg, taskID, deploymentID, nodeName, operation)
}

func main() {
	def := []byte(`tosca_definitions_version: yorc_tosca_simple_yaml_1_0

metadata:
  template_name: yorc-my-types
  template_author: Yorc
  template_version: 1.0.0

imports:
  - yorc: <yorc-types.yml>

artifact_types:
  yorc.artifacts.Implementation.MyImplementation:
    derived_from: tosca.artifacts.Implementation
    description: My dummy implementation artifact
    file_ext: [ "myext" ]

node_types:
  yorc.my.types.Compute:
    derived_from: tosca.nodes.Compute

  yorc.my.types.Soft:
    derived_from: tosca.nodes.SoftwareComponent
    interfaces:
      Standard:
        create: dothis.myext

`)

	plugin.Serve(&plugin.ServeOpts{
		DelegateFunc: func() prov.DelegateExecutor {
			return new(myDelegateExecutor)
		},
		DelegateSupportedTypes: []string{`yorc\.my\.types\..*`},
		Definitions: map[string][]byte{
			"my-def.yaml": def,
		},
		OperationFunc: func() prov.OperationExecutor {
			return new(myOperationExecutor)
		},
		OperationSupportedArtifactTypes: []string{"org.alien4cloud.artifacts.AnsiblePlaybook","alien.artifacts.AnsiblePlaybook"},
	})


}
