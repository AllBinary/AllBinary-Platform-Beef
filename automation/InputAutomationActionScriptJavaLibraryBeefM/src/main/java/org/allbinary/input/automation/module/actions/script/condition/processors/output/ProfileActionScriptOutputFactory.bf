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

    public class ProfileActionScriptOutputFactory
    {
    

        public this()
        {
        }
    

        public static ProfileActionScriptOutputInterface getInstance(Node node)
        {
        ProfileActionScriptOutputInterface profileActionScriptOutputInterface = null;
        if (DomSearchHelper.getNodeNoThrow(ImageActionScriptOutputData.NAME, node.getChildNodes()) != null)
        {
            profileActionScriptOutputInterface = new ImageActionScriptOutput(node);
        }
        else
        {
            { JR.Throw(new JException("No Such ActionScript Output")); return default; }
        }
        return profileActionScriptOutputInterface;
        }
    }
}

