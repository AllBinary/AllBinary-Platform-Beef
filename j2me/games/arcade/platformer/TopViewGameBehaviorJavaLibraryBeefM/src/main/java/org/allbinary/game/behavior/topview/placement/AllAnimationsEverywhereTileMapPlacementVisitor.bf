// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2022 AllBinary 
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

    public class AllAnimationsEverywhereTileMapPlacementVisitor : TileMapPlacementVisitor
    {

        public this()
        {
        }
    

        public override void visit(TiledMap lastMap, int32[][] mapData)
        {
        int32 size = ((int32)mapData.Count);
        int32 size2 = ((int32)mapData[0].Count) - 7;
        for (int32 index = 0; index < size; index++)
        {
            for (int32 index2 = 0; index2 < size2; index2 += 7)
            {
                mapData[index][index2] = 1;
                mapData[index][index2 + 1] = 17;
                mapData[index][index2 + 2] = 33;
                mapData[index][index2 + 3] = 49;
                mapData[index][index2 + 4] = 65;
                mapData[index][index2 + 5] = 81;
                mapData[index][index2 + 6] = 97;
            }
        }
        }
    }
}

