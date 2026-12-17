@wrapMethod(W3Poster)
function OnStartedObservingPoster()
{
    var interactionModule : CR4HudModuleInteractions;
    var hud : CR4ScriptedHud;

    if (blendInTime == 0)
        blendInTime = 1;

    if (blendOutTime == 0)
        blendOutTime = 1;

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