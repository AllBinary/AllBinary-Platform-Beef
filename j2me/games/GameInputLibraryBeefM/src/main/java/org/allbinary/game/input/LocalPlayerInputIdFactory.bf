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

    public class LocalPlayerInputIdFactory
    {
        public LogUtil logUtil;
        public int32 MAX_NUMBER_OF_PLAYERS;
        public int32 MAX_FAST_DEVICEID;
        public int32[] deviceIdToplayerId;
        public int32[] playerIdToDeviceId;
        public bool[] playersInPlay;
        public int32 totalDevicesMapped;
        public static LocalPlayerInputIdFactory instance;

        static this()
        {
            LocalPlayerInputIdFactory.instance = new LocalPlayerInputIdFactory();
        }

        public void jfields_LocalPlayerInputIdFactory()
        {
            this.logUtil = LogUtil.getInstance();
            this.MAX_NUMBER_OF_PLAYERS = 6;
            this.MAX_FAST_DEVICEID = 65;
            this.deviceIdToplayerId = new int32[this.MAX_FAST_DEVICEID];
            this.playerIdToDeviceId = new int32[this.MAX_NUMBER_OF_PLAYERS];
            this.playersInPlay = new bool[this.MAX_NUMBER_OF_PLAYERS];
            this.totalDevicesMapped = 0;
        }
    

        public this()
        {
            this.jfields_LocalPlayerInputIdFactory();
        for (int32 index = ((int32)this.deviceIdToplayerId.Count) - 1; index >= 0; index--)
        {
            this.deviceIdToplayerId[index] = -1;
        }
        }
    

        public static LocalPlayerInputIdFactory getInstance()
        {
        return LocalPlayerInputIdFactory.instance;
        }
    

        public virtual int32 getDeviceId(int32 playerInputId)
        {
        return this.playerIdToDeviceId[playerInputId];
        }
    

        public virtual int32 getPlayerForDevice(int32 deviceId)
        {
        int32 index = 0;
        if (deviceId < this.MAX_FAST_DEVICEID)
        {
            int32 playerInputId = this.deviceIdToplayerId[deviceId];
            if (playerInputId != (-1))
            {
                return playerInputId;
            }
        }
        else
        {
            for (index = this.totalDevicesMapped - 1; index >= 0; index--)
            {
                if (this.playerIdToDeviceId[index] == deviceId)
                {
                    return index;
                }
            }
        }
        index = this.totalDevicesMapped;
        if (deviceId < this.MAX_FAST_DEVICEID)
        {
            this.deviceIdToplayerId[deviceId] = index;
        }
        else
        {
            this.logUtil.putF(JR.toString(new StringMaker().append_("Added DeviceId: ").appendint(deviceId).append_(" beyond fast Id list")), this, "getPlayerForDevice");
        }
        this.playerIdToDeviceId[index] = deviceId;
        AnalogLocationInputFactory.getInstance().addPlayer(this.totalDevicesMapped);
        this.totalDevicesMapped++;
        this.logUtil.putF(JR.toString(new StringMaker().append_("Added DeviceId: ").appendint(deviceId).append_(" at: ").appendint(index).append_(" Total: ").appendint(this.totalDevicesMapped)), this, "getPlayerForDevice");
        return index;
        }
    

        public virtual int32 getTotalDevicesInPlay()
        {
        int32 total = 0;
        for (int32 index = this.totalDevicesMapped - 1; index >= 0; index--)
        {
            if (this.playersInPlay[index] == true)
            {
                total++;
            }
        }
        return total;
        }
    

        public virtual bool isPlayerInPlay(int32 playerInputId)
        {
        return this.playersInPlay[playerInputId];
        }
    

        public virtual void setPlayerInPlay(int32 playerInputId)
        {
        this.logUtil.putF(JR.toString(new StringMaker().append_("Setting PlayerInPlay with playerInputId: ").appendint(playerInputId)), this, "setPlayerInPlay");
        this.playersInPlay[playerInputId] = true;
        }
    

        public virtual void setPlayerOutOfPlay(int32 playerInputId)
        {
        this.logUtil.putF(JR.toString(new StringMaker().append_("Setting PlayerOutOfPlay with playerInputId: ").appendint(playerInputId)), this, "setPlayerOutOfPlay");
        this.playersInPlay[playerInputId] = false;
        }
    

        public virtual bool[] getPlayersInPlay()
        {
        return this.playersInPlay;
        }
    }
}

