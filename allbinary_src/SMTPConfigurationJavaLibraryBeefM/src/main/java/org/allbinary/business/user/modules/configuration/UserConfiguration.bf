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

    public class UserConfiguration : UserConfigurationInterface
    {
        public UserEmailConfigurationInterface userEmailConfigurationInterface;
        public TimeCreated timeCreated;
        public TimeLastModified timeLastModified;
    

        public this()
        {
        this.userEmailConfigurationInterface = ((UserEmailConfigurationInterface)(Object)(new UserEmailConfiguration()));
        this.timeCreated = new TimeCreated(0);
        this.timeLastModified = new TimeLastModified(0);
        }
    

        public this(HashMap hashMap)
        {
        this.userEmailConfigurationInterface = ((UserEmailConfigurationInterface)(Object)(new UserEmailConfiguration(hashMap)));
        this.timeCreated = new TimeCreated(((String)(Object)(hashMap.get(EntryData.getInstance().TIMECREATED))));
        this.timeLastModified = new TimeLastModified(((String)(Object)(hashMap.get(EntryData.getInstance().LASTMODIFIED))));
        }
    

        public virtual UserEmailConfigurationInterface getUserEmailConfigurationInterface()
        {
        return this.userEmailConfigurationInterface;
        }
    

        public virtual void setUserEmailConfigurationInterface(UserEmailConfigurationInterface userEmailConfigurationInterface)
        {
        this.userEmailConfigurationInterface = userEmailConfigurationInterface;
        }
    

        public virtual TimeCreated getTimeCreated()
        {
        return this.timeCreated;
        }
    

        public virtual TimeLastModified getTimeLastModified()
        {
        return this.timeLastModified;
        }
    

        public virtual void setTimeCreated(TimeCreated timeCreated)
        {
        this.timeCreated = timeCreated;
        }
    

        public virtual void setTimeLastModified(TimeLastModified timeLastModified)
        {
        this.timeLastModified = timeLastModified;
        }
    }
}

