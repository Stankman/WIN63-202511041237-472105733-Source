package com.sulake.habbo.groups
{
   import _SafePkg_162._SafeCls_1444;
   import _SafePkg_162._SafeCls_1443;
   import _SafePkg_162._SafeCls_2010;
   import _SafePkg_162._SafeCls_1997;
   import _SafePkg_162._SafeCls_1464;
   import _SafePkg_166._SafeCls_1105;
   import _SafePkg_166._SafeCls_1137;
   import _SafePkg_166._SafeCls_362;
   import _SafePkg_166._SafeCls_1216;
   import _SafePkg_166._SafeCls_1027;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.ISelectableWindow;
   import com.sulake.core.window.components.ITabContextWindow;
   import com.sulake.core.window.components.ITextFieldWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6062;
   import com.sulake.core.window.components._SafeCls_6144;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.core.window.components._SafeCls_6138;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.core.window.utils._SafeCls_5964;
   import com.sulake.habbo.groups.badge.BadgeEditorCtrl;
   import com.sulake.habbo.groups.events.GuildSettingsChangedInManageEvent;
   import com.sulake.habbo.window.widgets._SafeCls_6241;
   import flash.display.BitmapData;
   
   public class GuildManagementWindowCtrl implements _SafeCls_47
   {
      
      private static const VIEW_IDENTITY:int = 1;
      
      private static const VIEW_BADGE:int = 2;
      
      private static const VIEW_COLORS:int = 3;
      
      private static const VIEW_CONFIRM:int = 4;
      
      private static const VIEW_SETTINGS:int = 5;
      
      private static const _SafeStr_10812:int = 43;
      
      private static const _SafeStr_10904:int = 69;
      
      private static const EDIT_HEADER_TEXTS_OFFSET:int = -20;
      
      private static const CREATE_HEADER_BITMAP_OFFSET:int = 36;
      
      private static const STEP_TITLE_Y_OFFSET_ACTIVE:int = 5;
      
      private static const STEP_TITLE_Y_OFFSET_INACTIVE:int = 9;
      
      private static const STEP_TITLE_CREDIT_Y_OFFSET_ACTIVE:int = 6;
      
      private static const STEP_TITLE_CREDIT_Y_OFFSET_INACTIVE:int = 10;
      
      private static const MAX_DESCRIPTION_LENGTH:int = 255;
      
      private static const MAX_NAME_LENGTH:int = 30;
      
      private var _SafeStr_2590:HabboGroupsManager;
      
      private var _window:_SafeCls_5986;
      
      private var _SafeStr_6688:BadgeEditorCtrl;
      
      private var _SafeStr_6726:ColorGridCtrl;
      
      private var _SafeStr_6729:ColorGridCtrl;
      
      private var _SafeStr_7637:_SafeCls_6162;
      
      private var _SafeStr_8818:Boolean = false;
      
      private var _SafeStr_7593:int = 0;
      
      private var _SafeStr_2158:_SafeCls_1443;
      
      private var _SafeStr_6605:int = 1;
      
      public function GuildManagementWindowCtrl(param1:HabboGroupsManager)
      {
         super();
         _SafeStr_2590 = param1;
         _SafeStr_6688 = new BadgeEditorCtrl(_SafeStr_2590);
         _SafeStr_6726 = new ColorGridCtrl(_SafeStr_2590,onPrimaryColorSelected);
         _SafeStr_6729 = new ColorGridCtrl(_SafeStr_2590,onSecondaryColorSelected);
         _SafeStr_7637 = new _SafeCls_6162();
      }
      
      public function dispose() : void
      {
         _SafeStr_2590 = null;
         if(_window)
         {
            _window.dispose();
            _window = null;
         }
         if(_SafeStr_6688)
         {
            _SafeStr_6688.dispose();
            _SafeStr_6688 = null;
         }
         if(_SafeStr_6726)
         {
            _SafeStr_6726.dispose();
            _SafeStr_6726 = null;
         }
         if(_SafeStr_6729)
         {
            _SafeStr_6729.dispose();
            _SafeStr_6729 = null;
         }
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_2590 == null;
      }
      
      private function prepare() : void
      {
         if(_window != null)
         {
            return;
         }
         _window = _SafeCls_6138(_SafeStr_2590.getXmlWindow("group_management_window"));
         _window.findChildByTag("close").procedure = onCloseWindow;
         _window.center();
         _window.findChildByName("create_room_link_region").procedure = onCreateRoomLink;
         _window.findChildByName("cancel_link_region").procedure = onCancelLink;
         _window.findChildByName("next_step_button").procedure = onNextStep;
         _window.findChildByName("previous_step_link_region").procedure = onPreviousStep;
         _window.findChildByName("buy_button").procedure = onBuy;
         _window.findChildByName("vip_required_region").procedure = onGetVip;
         _window.addEventListener("WE_DEACTIVATED",onWindowUnActivated);
         _window.findChildByName("edit_tab_1").procedure = onTab;
         _window.findChildByName("edit_tab_2").procedure = onTab;
         _window.findChildByName("edit_tab_3").procedure = onTab;
         _window.findChildByName("edit_tab_5").procedure = onTab;
         _window.findChildByName("reset_badge").procedure = onBadgeReset;
         _window.findChildByName("reset_colors").procedure = onColorReset;
         _window.findChildByName("step_1_members_region").procedure = onMembersClick;
         _SafeStr_7637.prepare(_window);
      }
      
      public function onFlatCreated(param1:int, param2:String) : void
      {
         if(_window != null && Boolean(_window.visible) && _SafeStr_2158 != null && !_SafeStr_2158.exists)
         {
            _SafeStr_2158.ownedRooms.splice(0,0,new _SafeCls_1997(param1,param2,false));
            prepareRoomSelection();
            this.getBaseDropMenu().selection = 0;
         }
      }
      
      public function onSubscriptionChange() : void
      {
         if(_window != null && Boolean(_window.visible) && _SafeStr_2158 != null && !_SafeStr_2158.exists && _SafeStr_6605 == 4)
         {
            refresh();
         }
      }
      
      public function refresh() : void
      {
         var _loc2_:int = 0;
         var _loc1_:_SafeCls_5959 = null;
         prepare();
         var _loc3_:Boolean = !_SafeStr_2158.exists || Boolean(_SafeStr_2158.isOwner);
         _window.findChildByName("edit_tab_1").visible = _loc3_;
         _window.findChildByName("edit_tab_2").visible = _loc3_;
         _window.findChildByName("edit_tab_3").visible = _loc3_;
         _window.findChildByName("edit_tab_5").visible = _loc3_;
         _loc2_ = 1;
         while(_loc2_ <= 5)
         {
            getStepContainer(_loc2_).visible = _SafeStr_6605 == _loc2_;
            _loc1_ = _window.findChildByName("header_pic_bitmap_step_" + _loc2_);
            _loc1_.y = _SafeStr_2158.exists ? 0 : 36;
            _loc1_.visible = _SafeStr_6605 == _loc2_;
            _loc2_++;
         }
         _window.findChildByName("header_caption_txt").caption = getStepCaption();
         _window.findChildByName("header_desc_txt").caption = getStepDesc();
         _window.findChildByName("header_pic_bitmap");
         _window.findChildByName("header_caption_txt").y = 43 + getHeaderTextOffset();
         _window.findChildByName("header_desc_txt").y = 69 + getHeaderTextOffset();
         _window.findChildByName("edit_guild_tab_context").visible = _SafeStr_2158.exists;
         _window.findChildByName("footer_cont").visible = !_SafeStr_2158.exists;
         _window.findChildByName("reset_badge").visible = false;
         _window.findChildByName("reset_colors").visible = false;
         if(_SafeStr_6605 == 2)
         {
            if(!_SafeStr_2158.exists)
            {
               _SafeStr_2590.trackGoogle("groupPurchase","step2_badge");
            }
            if(!_SafeStr_6688.isIntialized)
            {
               _SafeStr_6688.createWindow(getStepContainer(2),_SafeStr_2158.badgeSettings);
               _SafeStr_6688.resetLayerOptions(_SafeStr_2158.badgeSettings);
            }
            _window.findChildByName("reset_badge").visible = _SafeStr_2158.exists;
         }
         if(_SafeStr_6605 == 3)
         {
            if(!_SafeStr_2158.exists)
            {
               _SafeStr_2590.trackGoogle("groupPurchase","step3_colors");
            }
            if(!_SafeStr_6726.isInitialized)
            {
               _SafeStr_6726.createAndAttach(getStepContainer(3),"guild_primary_color_selector",_SafeStr_2590.guildEditorData.guildPrimaryColors);
               if(_SafeStr_2158.exists)
               {
                  _SafeStr_6726.setSelectedColorById(_SafeStr_2158.primaryColorId);
               }
               else
               {
                  _SafeStr_6726.setSelectedColorById(_SafeStr_2590.guildEditorData.findMatchingPrimaryColorId(_SafeStr_6688.primaryColorIndex));
               }
            }
            if(!_SafeStr_6729.isInitialized)
            {
               _SafeStr_6729.createAndAttach(getStepContainer(3),"guild_secondary_color_selector",_SafeStr_2590.guildEditorData.guildSecondaryColors);
               if(_SafeStr_2158.exists)
               {
                  _SafeStr_6729.setSelectedColorById(_SafeStr_2158.secondaryColorId);
               }
               else
               {
                  _SafeStr_6729.setSelectedColorById(_SafeStr_2590.guildEditorData.findMatchingSecondaryColorId(_SafeStr_6688.secondaryColorIndex));
               }
            }
            _window.findChildByName("reset_colors").visible = _SafeStr_2158.exists;
         }
         if(_SafeStr_6605 == 5)
         {
            if(!_SafeStr_7637.isInitialized)
            {
               _SafeStr_7637.refresh(_SafeStr_2158);
            }
         }
         if(_SafeStr_6605 == 4)
         {
            if(!_SafeStr_2158.exists)
            {
               _SafeStr_2590.trackGoogle("groupPurchase","step4_confirm");
            }
            updateConfirmPreview();
         }
         if(_SafeStr_6605 == 1)
         {
            if(!_SafeStr_2158.exists)
            {
               _SafeStr_2590.trackGoogle("groupPurchase","step1_identity");
            }
            else
            {
               _SafeStr_2590.windowManager.registerLocalizationParameter("group.membercount","totalMembers","" + _SafeStr_2158.membershipCount);
               _window.findChildByName("step_1_members_txt").caption = _SafeStr_2590.localization.getLocalization("group.membercount");
            }
            _window.findChildByName("base_label").visible = !_SafeStr_2158.exists;
            _window.findChildByName("base_dropmenu").visible = !_SafeStr_2158.exists;
            _window.findChildByName("base_warning").visible = !_SafeStr_2158.exists;
            _window.findChildByName("create_room_link_region").visible = !_SafeStr_2158.exists;
            _window.findChildByName("step_1_members_region").visible = data.exists;
         }
         refreshCreateHeader();
      }
      
      private function updateConfirmPreview() : void
      {
         var _loc1_:BitmapData = null;
         var _loc5_:_SafeCls_6139 = null;
         var _loc2_:_SafeCls_2010 = null;
         var _loc4_:_SafeCls_5959 = null;
         var _loc6_:_SafeCls_2010 = null;
         var _loc3_:_SafeCls_5959 = null;
         if(_SafeStr_2590.guildEditorData == null || _window == null)
         {
            return;
         }
         if(_SafeStr_6688.isIntialized)
         {
            _loc1_ = _SafeStr_6688.getBadgeBitmap();
            _loc5_ = _window.findChildByName("badge_preview_image") as _SafeCls_6139;
            if(_loc1_ != null && _loc5_ != null)
            {
               _loc5_.bitmap = _loc1_;
            }
         }
         if(_SafeStr_6726.isInitialized)
         {
            _loc2_ = _SafeStr_6726.getSelectedColorData();
            _loc4_ = _window.findChildByName("badge_preview_primary_color_top");
            if(_loc2_ != null && _loc4_ != null)
            {
               _loc4_.color = _loc2_.color;
            }
         }
         if(_SafeStr_6729.isInitialized)
         {
            _loc6_ = _SafeStr_6729.getSelectedColorData();
            _loc3_ = _window.findChildByName("badge_preview_secondary_color_top");
            if(_loc6_ != null && _loc3_ != null)
            {
               _loc3_.color = _loc6_.color;
            }
         }
         if(_SafeStr_2590.hasVip)
         {
            _window.findChildByName("buy_button").enable();
            _window.findChildByName("buy_border").color = 16761600;
         }
         else
         {
            _window.findChildByName("buy_border").color = 11184810;
            _window.findChildByName("buy_button").disable();
         }
         _window.findChildByName("vip_required_border").visible = !_SafeStr_2590.hasVip;
         _window.findChildByName("confirmation_caption").caption = ITextWindow(_window.findChildByName("name_txt")).text;
      }
      
      private function getHeaderTextOffset() : int
      {
         return _SafeStr_2158.exists ? -20 : 0;
      }
      
      private function refreshCreateHeader() : void
      {
         var _loc1_:int = 0;
         _window.findChildByName("steps_header_cont").visible = !_SafeStr_2158.exists;
         if(_SafeStr_2158.exists)
         {
            return;
         }
         _window.findChildByName("next_step_button").visible = hasNextStep();
         _window.findChildByName("previous_step_link_region").visible = hasPreviousStep();
         _window.findChildByName("cancel_link_region").visible = !hasPreviousStep();
         _window.findChildByName("buy_border").visible = !hasNextStep();
         _loc1_ = 1;
         while(_loc1_ <= 4)
         {
            getStepHeader(_loc1_,false).visible = _loc1_ != _SafeStr_6605;
            getStepHeader(_loc1_,true).visible = _loc1_ == _SafeStr_6605;
            _window.findChildByName("step_title_" + _loc1_).y = _loc1_ == _SafeStr_6605 ? 5 : 9;
            _loc1_++;
         }
         _window.findChildByName("gcreate_icon_credit").y = _SafeStr_6605 == 4 ? 6 : 10;
      }
      
      private function getStepHeader(param1:int, param2:Boolean) : _SafeCls_5959
      {
         return _window.findChildByName("gcreate_" + param1 + "_" + (param2 ? "1" : "0"));
      }
      
      private function getStepContainer(param1:int) : _SafeCls_5986
      {
         return _SafeCls_5986(_window.findChildByName("step_cont_" + param1));
      }
      
      private function getStepCaption() : String
      {
         var _loc1_:String = (_SafeStr_2158.exists ? "group.edit.tabcaption." : "group.create.stepcaption.") + _SafeStr_6605;
         return _SafeStr_2590.localization.getLocalization(_loc1_,_loc1_);
      }
      
      private function getStepDesc() : String
      {
         var _loc1_:String = (_SafeStr_2158.exists ? "group.edit.tabdesc." : "group.create.stepdesc.") + _SafeStr_6605;
         return _SafeStr_2590.localization.getLocalization(_loc1_,_loc1_);
      }
      
      public function onGuildCreationInfo(param1:_SafeCls_1464) : void
      {
         _SafeStr_2158 = param1;
         _SafeStr_6605 = 1;
         _SafeStr_7593 = 0;
         refresh();
         refreshBadgeImage();
         setupInputs();
         _SafeStr_2590.localization.registerParameter("group.create.confirm.buyinfo","amount","" + param1.costInCredits);
         _window.visible = true;
         _window.activate();
      }
      
      public function onGuildEditInfo(param1:_SafeCls_1444) : void
      {
         _SafeStr_2158 = param1;
         _SafeStr_6605 = 1;
         _SafeStr_7593 = 0;
         refresh();
         refreshBadgeImage();
         setupInputs();
         var _loc2_:ITabContextWindow = ITabContextWindow(_window.findChildByName("edit_guild_tab_context"));
         var _loc3_:ISelectableWindow = ISelectableWindow(_window.findChildByName("edit_tab_" + _SafeStr_6605));
         _loc2_.selector.setSelected(_loc3_);
         _window.visible = true;
         _window.activate();
      }
      
      private function setupInputs() : void
      {
         ITextWindow(_window.findChildByName("name_txt")).text = _SafeStr_2158.groupName;
         ITextWindow(_window.findChildByName("desc_txt")).text = _SafeStr_2158.groupDesc;
         prepareRoomSelection();
         _SafeStr_6688.resetLayerOptions(_SafeStr_2158.badgeSettings);
         _SafeStr_6726.setSelectedColorById(_SafeStr_2158.primaryColorId);
         _SafeStr_6729.setSelectedColorById(_SafeStr_2158.secondaryColorId);
         _SafeStr_7637.refresh(_SafeStr_2158);
      }
      
      private function onTab(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WE_SELECT" || param2.id == _SafeStr_6605)
         {
            return;
         }
         if(!validateView())
         {
            param1.preventDefault();
            return;
         }
         saveView();
         _SafeStr_6605 = param2.id;
         refresh();
      }
      
      private function onColorReset(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type == "WME_CLICK")
         {
            if(_SafeStr_6726.isInitialized)
            {
               _SafeStr_6726.setSelectedColorById(_SafeStr_2158.primaryColorId);
            }
            if(_SafeStr_6729.isInitialized)
            {
               _SafeStr_6729.setSelectedColorById(_SafeStr_2158.secondaryColorId);
            }
         }
      }
      
      private function onBadgeReset(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type == "WME_CLICK" && _SafeStr_6688.isIntialized)
         {
            _SafeStr_6688.resetLayerOptions(_SafeStr_2158.badgeSettings);
         }
      }
      
      private function onMembersClick(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type == "WME_CLICK" && Boolean(_SafeStr_2158.exists) && _SafeStr_2590.guildMembersWindowCtrl != null)
         {
            _SafeStr_2590.trackGoogle("groupManagement","groupMembers");
            _SafeStr_2590.guildMembersWindowCtrl.onMembersClick(_SafeStr_2158.groupId,0);
         }
      }
      
      private function onCancelLink(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         close();
      }
      
      private function onCreateRoomLink(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         _SafeStr_2590.navigator.startRoomCreation();
      }
      
      private function onNextStep(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         if(!validateView())
         {
            return;
         }
         _SafeStr_6605 = limitStep(_SafeStr_6605 + 1);
         refresh();
      }
      
      private function onPreviousStep(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         if(!validateView())
         {
            return;
         }
         _SafeStr_6605 = limitStep(_SafeStr_6605 - 1);
         refresh();
      }
      
      private function onBuy(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         if(!_SafeStr_2158.exists)
         {
            _SafeStr_2590.trackGoogle("groupPurchase","buyGroup");
         }
         sendCreateGuildMessage();
      }
      
      private function onGetVip(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         if(!_SafeStr_2158.exists)
         {
            _SafeStr_2590.trackGoogle("groupPurchase","buyVip");
         }
         _SafeStr_2590.openVipPurchase("GuildManagementWindowCtrl");
      }
      
      private function showAlert(param1:String, param2:String) : void
      {
         if(!_SafeStr_8818)
         {
            _SafeStr_8818 = true;
            _SafeStr_2590.windowManager.alert(param1,param2,0,onAlertClose);
         }
      }
      
      private function onAlertClose(param1:_SafeCls_5964, param2:_SafeCls_5966) : void
      {
         param1.dispose();
         _SafeStr_8818 = false;
      }
      
      private function validateView() : Boolean
      {
         var _loc2_:String = null;
         var _loc3_:_SafeCls_1997 = null;
         var _loc4_:String = null;
         var _loc1_:Array = null;
         switch(_SafeStr_6605 - 1)
         {
            case 0:
               _loc2_ = ITextFieldWindow(_window.findChildByName("name_txt")).text;
               if(!_SafeStr_2158.exists)
               {
                  _loc3_ = resolveBaseRoom();
                  if(_loc2_ == null || _loc2_.length == 0 || _loc3_ == null || _loc3_.roomId == 0)
                  {
                     showAlert("${group.edit.error.title}","${group.edit.error.no.name.or.room.selected}");
                     return false;
                  }
                  if(_loc3_.hasControllers && _SafeStr_7593 != _loc3_.roomId)
                  {
                     _SafeStr_7593 = _loc3_.roomId;
                     showAlert("${group.edit.error.warning}","${group.edit.error.controllers}");
                     return false;
                  }
               }
               if(_loc2_.length > 30)
               {
                  showAlert("${group.edit.error.title}","${group.edit.error.name.length}");
                  return false;
               }
               _loc4_ = ITextFieldWindow(_window.findChildByName("desc_txt")).text;
               if(_loc4_ != null && _loc4_.length >= 255)
               {
                  showAlert("${group.edit.error.title}","${group.edit.error.desc.length}");
                  return false;
               }
               return true;
               break;
            case 1:
               _loc1_ = _SafeStr_6688.isIntialized ? _SafeStr_6688.getBadgeSettings() : _SafeStr_2158.badgeSettings;
               _SafeStr_6688.onViewChange();
               return true;
            case 2:
               if(_SafeStr_6726.getSelectedColorData() == null || _SafeStr_6729.getSelectedColorData() == null)
               {
                  showAlert("${group.edit.error.title}","${group.edit.error.no.color.selected}");
                  return false;
               }
               return true;
               break;
            default:
               return true;
         }
      }
      
      private function saveView() : void
      {
         var _loc3_:String = null;
         var _loc5_:String = null;
         var _loc1_:Array = null;
         var _loc2_:int = 0;
         var _loc4_:int = 0;
         switch(_SafeStr_6605 - 1)
         {
            case 0:
               _loc3_ = ITextFieldWindow(_window.findChildByName("name_txt")).text;
               _loc5_ = ITextFieldWindow(_window.findChildByName("desc_txt")).text;
               if(_SafeStr_2158.isOwner)
               {
                  _SafeStr_2590.send(new _SafeCls_1137(_SafeStr_2158.groupId,_loc3_,_loc5_));
               }
               _SafeStr_2590.events.dispatchEvent(new GuildSettingsChangedInManageEvent("GSCIME_GUILD_VISUAL_SETTINGS_CHANGED",_SafeStr_2158.groupId));
               return;
            case 1:
               _loc1_ = _SafeStr_6688.isIntialized ? _SafeStr_6688.getBadgeSettings() : _SafeStr_2158.badgeSettings;
               if(_SafeStr_2158.isOwner)
               {
                  _SafeStr_2590.send(new _SafeCls_1027(_SafeStr_2158.groupId,_loc1_));
               }
               _SafeStr_2590.events.dispatchEvent(new GuildSettingsChangedInManageEvent("GSCIME_GUILD_VISUAL_SETTINGS_CHANGED",_SafeStr_2158.groupId));
               break;
            case 2:
               _loc2_ = _SafeStr_6726.isInitialized ? _SafeStr_6726.getSelectedColorId() : int(_SafeStr_2158.primaryColorId);
               _loc4_ = _SafeStr_6729.isInitialized ? _SafeStr_6729.getSelectedColorId() : int(_SafeStr_2158.secondaryColorId);
               if(_SafeStr_2158.isOwner)
               {
                  _SafeStr_2590.send(new _SafeCls_1216(_SafeStr_2158.groupId,_loc2_,_loc4_));
               }
               _SafeStr_2590.events.dispatchEvent(new GuildSettingsChangedInManageEvent("GSCIME_GUILD_VISUAL_SETTINGS_CHANGED",_SafeStr_2158.groupId));
               break;
            case 4:
               if(_SafeStr_2158.isOwner)
               {
                  _SafeStr_2590.send(new _SafeCls_1105(_SafeStr_2158.groupId,_SafeStr_7637.guildType,_SafeStr_7637.rightsLevel));
               }
               _SafeStr_7637.resetModified();
         }
      }
      
      private function sendCreateGuildMessage() : void
      {
         var _loc3_:String = ITextFieldWindow(_window.findChildByName("name_txt")).text;
         var _loc5_:String = ITextFieldWindow(_window.findChildByName("desc_txt")).text;
         var _loc6_:_SafeCls_1997 = resolveBaseRoom();
         var _loc1_:Array = _SafeStr_6688.isIntialized ? _SafeStr_6688.getBadgeSettings() : _SafeStr_2158.badgeSettings;
         var _loc2_:int = _SafeStr_6726.isInitialized ? _SafeStr_6726.getSelectedColorId() : int(_SafeStr_2158.primaryColorId);
         var _loc4_:int = _SafeStr_6729.isInitialized ? _SafeStr_6729.getSelectedColorId() : int(_SafeStr_2158.secondaryColorId);
         _SafeStr_7593 = 0;
         _SafeStr_2590.send(new _SafeCls_362(_loc3_,_loc5_,_loc6_.roomId,_loc2_,_loc4_,_loc1_));
      }
      
      private function hasPreviousStep() : Boolean
      {
         return _SafeStr_6605 != limitStep(_SafeStr_6605 - 1);
      }
      
      private function hasNextStep() : Boolean
      {
         return _SafeStr_6605 != limitStep(_SafeStr_6605 + 1);
      }
      
      private function limitStep(param1:int) : int
      {
         return Math.max(1,Math.min(param1,4));
      }
      
      private function getBaseDropMenu() : _SafeCls_6144
      {
         return _SafeCls_6144(_window.findChildByName("base_dropmenu"));
      }
      
      private function prepareRoomSelection() : void
      {
         var _loc2_:int = 0;
         var _loc4_:_SafeCls_1997 = null;
         var _loc1_:_SafeCls_6144 = getBaseDropMenu();
         var _loc3_:Array = [];
         var _loc5_:int = 0;
         _loc3_.push(_SafeStr_2590.localization.getLocalization("group.edit.base.select.room","group.edit.base.select.room"));
         _loc2_ = 0;
         while(_loc2_ < _SafeStr_2158.ownedRooms.length)
         {
            _loc4_ = _SafeStr_2158.ownedRooms[_loc2_];
            _loc3_.push(_loc4_.roomName);
            if(_loc4_.roomId == _SafeStr_2158.baseRoomId)
            {
               _loc5_ = _loc2_ + 1;
            }
            _loc2_++;
         }
         _loc1_.populate(_loc3_);
         if(_loc3_.length > 0)
         {
            _loc1_.selection = _loc5_;
         }
      }
      
      private function resolveBaseRoom() : _SafeCls_1997
      {
         var _loc1_:_SafeCls_6144 = _SafeCls_6144(_window.findChildByName("base_dropmenu"));
         var _loc2_:int = _loc1_.selection - 1;
         if(_loc2_ >= 0 && _loc2_ < _SafeStr_2158.ownedRooms.length && _SafeStr_2158.ownedRooms[_loc2_] != null)
         {
            return _SafeCls_1997(_SafeStr_2158.ownedRooms[_loc2_]);
         }
         return null;
      }
      
      private function onCloseWindow(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         if(_SafeStr_2158.exists)
         {
            if(!validateView())
            {
               return;
            }
            saveView();
         }
         close();
      }
      
      public function close() : void
      {
         if(_window != null)
         {
            _window.visible = false;
         }
      }
      
      public function onPrimaryColorSelected(param1:ColorGridCtrl) : void
      {
         var _loc3_:_SafeCls_2010 = null;
         var _loc2_:_SafeCls_5959 = _window.findChildByName("guild_color_primary_color_top");
         if(_loc2_ != null && _SafeStr_2590.guildEditorData != null && param1.selectedColorIndex >= 0 && param1.selectedColorIndex <= _SafeStr_2590.guildEditorData.guildPrimaryColors.length)
         {
            _loc3_ = _SafeStr_2590.guildEditorData.guildPrimaryColors[param1.selectedColorIndex];
            _loc2_.color = _loc3_.color;
         }
      }
      
      public function onSecondaryColorSelected(param1:ColorGridCtrl) : void
      {
         var _loc3_:_SafeCls_2010 = null;
         var _loc2_:_SafeCls_5959 = _window.findChildByName("guild_color_secondary_color_top");
         if(_SafeStr_2590.guildEditorData != null && param1.selectedColorIndex >= 0 && param1.selectedColorIndex <= _SafeStr_2590.guildEditorData.guildSecondaryColors.length)
         {
            _loc3_ = _SafeStr_2590.guildEditorData.guildSecondaryColors[param1.selectedColorIndex];
            _loc2_.color = _loc3_.color;
         }
      }
      
      public function get data() : _SafeCls_1443
      {
         return _SafeStr_2158;
      }
      
      private function refreshBadgeImage() : void
      {
         var _loc2_:_SafeCls_5959 = _window.findChildByName("step_1_badge");
         var _loc1_:_SafeCls_6241 = _SafeCls_6062(_window.findChildByName("group_logo")).widget as _SafeCls_6241;
         if(_loc1_ == null || _loc2_ == null)
         {
            return;
         }
         if(!_SafeStr_2158.exists)
         {
            _loc2_.visible = false;
            _loc2_.invalidate();
         }
         else
         {
            _loc1_.badgeId = _SafeStr_2158.badgeCode;
            _loc1_.groupId = _SafeStr_2158.groupId;
            _loc2_.visible = true;
            _loc2_.invalidate();
         }
      }
      
      private function onWindowUnActivated(param1:_SafeCls_5966) : void
      {
         if(_SafeStr_2158 != null && Boolean(_SafeStr_2158.exists) && _window != null && Boolean(_window.visible))
         {
            saveView();
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_362 = "_-QP"
 * @identifier _SafeCls_1027 = "_-dj"
 * @identifier _SafeCls_1105 = "_-02s"
 * @identifier _SafeCls_1137 = "_-93"
 * @identifier _SafeCls_1216 = "_-UR"
 * @identifier _SafeCls_1443 = "_-I2S"
 * @identifier _SafeCls_1444 = "_-31e"
 * @identifier _SafeCls_1464 = "_-jN"
 * @identifier _SafeCls_1997 = "_-bv"
 * @identifier _SafeCls_2010 = "_-T1A"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5964 = "_-H1p"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6062 = "_-I1g"
 * @identifier _SafeCls_6138 = "_-pT"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafeCls_6144 = "_-Qo"
 * @identifier _SafeCls_6162 = "_-G24"
 * @identifier _SafeCls_6241 = "_-aM"
 * @identifier _SafePkg_162 = "_-529"
 * @identifier _SafePkg_166 = "_-71J"
 * @identifier _SafeStr_2158 = "_-G1A"
 * @identifier _SafeStr_2590 = "_-H1t"
 * @identifier _SafeStr_6605 = "_-A2Y"
 * @identifier _SafeStr_6688 = "_-H27"
 * @identifier _SafeStr_6726 = "_-8K"
 * @identifier _SafeStr_6729 = "_-Kc"
 * @identifier _SafeStr_7593 = "_-A2x"
 * @identifier _SafeStr_7637 = "_-ih"
 * @identifier _SafeStr_8818 = "_-F1t"
 * @identifier _SafeStr_10812 = "_-5n"
 * @identifier _SafeStr_10904 = "_-qp"
 */
