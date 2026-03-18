//* This file is part of the MOOSE framework
//* https://mooseframework.inl.gov
//*
//* All rights reserved, see COPYRIGHT for full restrictions
//* https://github.com/idaholab/moose/blob/master/COPYRIGHT
//*
//* Licensed under LGPL 2.1, please see LICENSE for details
//* https://www.gnu.org/licenses/lgpl-2.1.html
#include "BioReactionTestApp.h"
#include "BioReactionApp.h"
#include "Moose.h"
#include "AppFactory.h"
#include "MooseSyntax.h"

InputParameters
BioReactionTestApp::validParams()
{
  InputParameters params = BioReactionApp::validParams();
  params.set<bool>("use_legacy_material_output") = false;
  params.set<bool>("use_legacy_initial_residual_evaluation_behavior") = false;
  return params;
}

BioReactionTestApp::BioReactionTestApp(const InputParameters & parameters) : MooseApp(parameters)
{
  BioReactionTestApp::registerAll(
      _factory, _action_factory, _syntax, getParam<bool>("allow_test_objects"));
}

BioReactionTestApp::~BioReactionTestApp() {}

void
BioReactionTestApp::registerAll(Factory & f, ActionFactory & af, Syntax & s, bool use_test_objs)
{
  BioReactionApp::registerAll(f, af, s);
  if (use_test_objs)
  {
    Registry::registerObjectsTo(f, {"BioReactionTestApp"});
    Registry::registerActionsTo(af, {"BioReactionTestApp"});
  }
}

void
BioReactionTestApp::registerApps()
{
  registerApp(BioReactionApp);
  registerApp(BioReactionTestApp);
}

/***************************************************************************************************
 *********************** Dynamic Library Entry Points - DO NOT MODIFY ******************************
 **************************************************************************************************/
// External entry point for dynamic application loading
extern "C" void
BioReactionTestApp__registerAll(Factory & f, ActionFactory & af, Syntax & s)
{
  BioReactionTestApp::registerAll(f, af, s);
}
extern "C" void
BioReactionTestApp__registerApps()
{
  BioReactionTestApp::registerApps();
}
