@addField(W3Poster)
private var hasCheckedToUseConfig : bool;

@addField(W3Poster)
private var useBlendInTimeFromConfig : bool;

@addField(W3Poster)
private var useBlendOutTimeFromConfig : bool;

@wrapMethod(W3Poster)
function OnStartedObservingPoster()
{
    var interactionModule : CR4HudModuleInteractions;
    var hud : CR4ScriptedHud;
    var configWrapper: CInGameConfigWrapper;
	var blendInTimeValueAsString: string;
    var blendOutTimeValueAsString: string;

    // check this once at the start, and store whether we want to pull the values from the config
    if (!hasCheckedToUseConfig)
    {
        if (blendInTime == 0)
            useBlendInTimeFromConfig = true;
        
        if (blendOutTime == 0)
            useBlendOutTimeFromConfig = true;
    
        hasCheckedToUseConfig = true;
    }

	configWrapper = theGame.GetInGameConfigWrapper();

    if (useBlendInTimeFromConfig)
    {
        blendInTimeValueAsString = configWrapper.GetVarValue('modPosterFixes', 'modPosterFixesBlendInDurationSeconds');
        blendInTime = StringToFloat(blendInTimeValueAsString);
    }
    
    if (useBlendOutTimeFromConfig)
    {
        blendOutTimeValueAsString = configWrapper.GetVarValue('modPosterFixes', 'modPosterFixesBlendOutDurationSeconds');
        blendOutTime = StringToFloat(blendOutTimeValueAsString);
    }

    wrappedMethod();

    hud = (CR4ScriptedHud)(theGame.GetHud());
    if (hud)
    {			
        interactionModule = (CR4HudModuleInteractions)(hud.GetHudModule(NameToString('InteractionsModule')));
        if (interactionModule)
        {
            interactionModule.ModcrabForceHideForPoster();
        }
    }
}

@addMethod(CR4HudModuleInteractions)
public function ModcrabForceHideForPoster()
{		
    m_previouslyShow = false;
    ShowElement(false, true);
}