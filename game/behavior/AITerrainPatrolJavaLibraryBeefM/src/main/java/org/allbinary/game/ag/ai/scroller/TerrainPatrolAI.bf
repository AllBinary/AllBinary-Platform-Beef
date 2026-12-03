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

    public class TerrainPatrolAI : PacePatrolAI
    {
        public TerrainEventListener terrainEventListener;
        public Angle DOWN;
        public BasicTerrainInfo CLIFF;

        public void jfields_TerrainPatrolAI()
        {
            this.terrainEventListener = new TerrainEventListener();
            this.DOWN = AngleFactory.getInstance().DOWN;
            this.CLIFF = new BasicTerrainInfo(this.DOWN);
        }
    

        public this(ABHashtable hashtable, AllBinaryLayer ownerLayerInterface, GameInput gameInput) : base(hashtable, ownerLayerInterface, gameInput)
        {
            this.jfields_TerrainPatrolAI();
        
        TerrainEventHandler.getInstance(ownerLayerInterface).addListener(this.terrainEventListener);
        this.terrainEventListener.onTerrainEvent(TerrainEventCircularStaticPool.getInstance().getNext(this.CLIFF));
        }
    

        public override void update()
        {
        base.update();
        this.changeDirectionIfCliffReached();
        }
    

        public void changeDirectionIfCliffReached()
        {
        BasicArrayList list = this.terrainEventListener.getList();
        int32 size = list.size();
        for (int32 index = 0; index < size; index++)
        {
            TerrainEvent terrainEvent = ((TerrainEvent)(Object)(list.removeAt(index)));
            BasicTerrainInfo basicTerrainInfo = terrainEvent.getBasicTerrainInfo();
            Angle angle = basicTerrainInfo.getAngle();
            if (JR.same(angle, this.DOWN))
            {
                this.nextDirection();
                if (!(this.isFollowLimitedByTerrain))
                {
                    this.logUtil.putF("Following Limited", this, "onTerrainEvent");
                    this.isFollowLimitedByTerrain = true;
                }
            }
        }
        }
    }
}

