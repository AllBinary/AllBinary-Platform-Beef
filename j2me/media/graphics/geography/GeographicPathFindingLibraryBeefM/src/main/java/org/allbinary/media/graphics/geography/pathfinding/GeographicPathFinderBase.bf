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

    public class GeographicPathFinderBase
    {
        public CommonStrings commonStrings;
        public static GeographicPathFinderBase NULL_GEOGRAPHIC_PATH_FINDER_BASE;

        static this()
        {
            GeographicPathFinderBase.NULL_GEOGRAPHIC_PATH_FINDER_BASE = new GeographicPathFinderBase();
        }

        public this()
        {
            this.jfields_GeographicPathFinderBase();
        }

        public void jfields_GeographicPathFinderBase()
        {
            this.commonStrings = CommonStrings.getInstance();
        }
    

        public virtual BasicArrayList searchTotalPath(BasicArrayList startPathFindingNodeList, BasicArrayList endPathFindingNodeList, int32 totalPaths)
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual BasicArrayList searchTotalPathN(BasicArrayList startPathFindingNodeList, BasicArrayList endPathFindingNodeList, int32 totalPaths, MultipassState multipassState)
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    }
}

