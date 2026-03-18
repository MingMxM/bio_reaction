#include "BioReactionApp.h"
#include "Moose.h"
#include "AppFactory.h"
#include "ModulesApp.h"
#include "MooseSyntax.h"

InputParameters
BioReactionApp::validParams()
{
  InputParameters params = MooseApp::validParams();
  params.set<bool>("use_legacy_material_output") = false;
  params.set<bool>("use_legacy_initial_residual_evaluation_behavior") = false;
  return params;
}

BioReactionApp::BioReactionApp(const InputParameters & parameters) : MooseApp(parameters)
{
  BioReactionApp::registerAll(_factory, _action_factory, _syntax);
}

BioReactionApp::~BioReactionApp() {}

void
BioReactionApp::registerAll(Factory & f, ActionFactory & af, Syntax & syntax)
{
  ModulesApp::registerAllObjects<BioReactionApp>(f, af, syntax);
  Registry::registerObjectsTo(f, {"BioReactionApp"});
  Registry::registerActionsTo(af, {"BioReactionApp"});

  /* register custom execute flags, action syntax, etc. here */
}

void
BioReactionApp::registerApps()
{
  registerApp(BioReactionApp);
}

/***************************************************************************************************
 *********************** Dynamic Library Entry Points - DO NOT MODIFY ******************************
 **************************************************************************************************/
extern "C" void
BioReactionApp__registerAll(Factory & f, ActionFactory & af, Syntax & s)
{
  BioReactionApp::registerAll(f, af, s);
}
extern "C" void
BioReactionApp__registerApps()
{
  BioReactionApp::registerApps();
}
