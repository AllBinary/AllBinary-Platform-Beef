// Generated Code Do Not Modify
//
// AllBinary Open License Version 1
// Copyright (c) 2011 AllBinary
// 
// By agreeing to this license you and any business entity you represent are
// legally bound to the AllBinary Open License Version 1 legal agreement.
// 
// You may obtain the AllBinary Open License Version 1 legal agreement from
// AllBinary or the root directory of AllBinary's AllBinary Platform repository.
// 
// Created By: Travis Berthelot
//  
namespace AllBinary
{

    public class ProfileActionScriptInputFactory
    {
    

        public this()
        {
        }
    

        public static ProfileActionScriptInputInterface getInstance(Node node)
        {
        ProfileActionScriptInputInterface profileActionScriptInputInterface = null;
        if (DomSearchHelper.getNodeNoThrow(KeyboardActionScriptInputData.NAME, node.getChildNodes()) != null)
        {
            profileActionScriptInputInterface = new KeyboardActionScriptInput(node);
        }
        else if (DomSearchHelper.getNodeNoThrow(MouseActionScriptInputData.NAME, node.getChildNodes()) != null)
        {
            profileActionScriptInputInterface = new MouseActionScriptInput(node);
        }
        else
        {
            { JR.Throw(new JException("No Such ActionScript Input")); return default; }
        }
        return profileActionScriptInputInterface;
        }
    }
}

