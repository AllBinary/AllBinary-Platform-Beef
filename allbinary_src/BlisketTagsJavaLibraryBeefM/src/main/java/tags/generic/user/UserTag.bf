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

    public class UserTag : StoreValidationTransformTag
    {
        public String role;
    

        public this()
        {
        }
    

        public virtual void setRole(String value)
        {
        this.role = value;
        this.getPropertiesHashMap().put(UserRoleData.NAME, this.role);
        }
    

        public override int32 doStartTag()
        {
        {
            if (this.getCommand() != null)
            {
                if (JString.compareTo(this.getCommand(), JR.cat(JR.str(GLOBALS2.EDIT), JR.str(GLOBALS2.EDIT))) == 0)
                {
                    this.setName("Edit Session Validation User View - i.e. User Profile Edit");
                    this.setObjectFile("views.generic.user.EditValidationView");
                }
                if (JString.compareTo(this.getCommand(), GLOBALS2.NEW) == 0)
                {
                    this.setName("New User View");
                    this.setObjectFile("views.generic.user.NewUserView");
                }
                else if (JString.compareTo(this.getCommand(), this.commonStrings.INSERT) == 0)
                {
                    this.setName("Add Validation User View");
                    this.setObjectFile("views.generic.user.AddValidationUserView");
                }
                else if (JString.compareTo(this.getCommand(), GLOBALS2.VIEW) == 0)
                {
                    this.setName("Validation User View");
                    this.setObjectFile("views.generic.user.ViewValidationUserView");
                }
                else if (JString.compareTo(this.getCommand(), GLOBALS2.EDIT) == 0)
                {
                    this.setName("Validation User View");
                    this.setObjectFile("views.generic.user.EditValidationUserView");
                }
                else if (JString.compareTo(this.getCommand(), this.commonStrings.UPDATE) == 0)
                {
                    this.setName("Update Validation User View");
                    this.setObjectFile("views.generic.user.UpdateValidationUserView");
                }
                else if (JString.compareTo(this.getCommand(), this.commonStrings.DELETE) == 0)
                {
                    this.setName("Delete Validation User View");
                    this.setObjectFile("views.generic.user.DeleteValidationUserView");
                }
                else if (JString.compareTo(this.getCommand(), GLOBALS2.BACKUP) == 0)
                {
                    { JR.Throw(new JException("View not implemented")); return default; }
                }
                else if (JString.compareTo(this.getCommand(), GLOBALS2.RESTORE) == 0)
                {
                    { JR.Throw(new JException("View not implemented")); return default; }
                }
                else if (JString.compareTo(this.getCommand(), this.commonStrings.DROP) == 0)
                {
                    { JR.Throw(new JException("View not implemented")); return default; }
                }
                else if (JString.compareTo(this.getCommand(), this.commonStrings.CREATE) == 0)
                {
                    { JR.Throw(new JException("View not implemented")); return default; }
                }
                else
                {
                    { JR.Throw(new JException(JR.cat("No Such View Command: ", JR.str(this.getCommand())))); return default; }
                }
                return base.doStartTag();
            }
            { JR.Throw(new JException("Command Null")); return default; }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            AbResponseHandler.sendJspTagRedirect(this.pageContext, e);
            return UserTag.SKIP_BODY;
        }
        }
    }
}

