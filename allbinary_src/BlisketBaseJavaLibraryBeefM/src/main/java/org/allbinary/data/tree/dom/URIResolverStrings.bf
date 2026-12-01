// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2025 AllBinary 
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

    public class URIResolverStrings
    {
        public String IMPORT_URL;
        public String ATTEMPT;
        public String BASE;
        public String NEW_PATH;
        public String NOTE;
        public String URL_GLOBAL;
        public String REQUIRED_EXTENSION;
        public String RESOLVE;
        public static URIResolverStrings instance;

        static this()
        {
            URIResolverStrings.instance = new URIResolverStrings();
        }

        public this()
        {
            this.jfields_URIResolverStrings();
        }

        public void jfields_URIResolverStrings()
        {
            this.IMPORT_URL = "/{import url}";
            this.ATTEMPT = "attempt to use xsl:import: href=";
            this.BASE = "\nBase= ";
            this.NEW_PATH = "\nNew path= ";
            this.NOTE = "\nNote: ";
            this.URL_GLOBAL = " is a urlglobal";
            this.REQUIRED_EXTENSION = "\nRequired Extension: ";
            this.RESOLVE = "resolve";
        }
    

        public static URIResolverStrings getInstance()
        {
        return URIResolverStrings.instance;
        }
    }
}

