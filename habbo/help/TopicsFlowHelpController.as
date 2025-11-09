package com.sulake.habbo.help
{
   import _SafePkg_253._SafeCls_2119;
   import _SafePkg_253._SafeCls_2072;
   import _SafePkg_374._SafeCls_834;
   import _SafePkg_374._SafeCls_537;
   import _SafePkg_374._SafeCls_498;
   import _SafePkg_374._SafeCls_509;
   import _SafePkg_374._SafeCls_422;
   import _SafePkg_374._SafeCls_634;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.ITextLinkWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6062;
   import com.sulake.core.window.components._SafeCls_6016;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.help.cfh.registry.chat.ChatRegistryItem;
   import com.sulake.habbo.help.cfh.registry.instantmessage.InstantMessageRegistryItem;
   import com.sulake.habbo.help.cfh.registry.user.UserRegistryItem;
   import com.sulake.habbo.utils.HabboWebTools;
   import com.sulake.habbo.window.utils.IModalDialog;
   import com.sulake.habbo.window.widgets.IIlluminaInputWidget;
   import com.sulake.habbo.window.widgets._SafeCls_6167;
   
   public class TopicsFlowHelpController implements _SafeCls_47
   {
      
      private static const START_CONTAINER:String = "start_container";
      
      private static const HELP_CONTAINER:String = "help_container";
      
      private static const USERS_CONTAINER:String = "users_container";
      
      private static const USER_CONTAINER:String = "user";
      
      private static const REASON_CONTAINER:String = "reason_container";
      
      private static const TOPIC_CONTAINER:String = "topic_container";
      
      private static const MESSAGE_CONTAINER:String = "message_container";
      
      private static const CHAT_CONTAINER:String = "chat_container";
      
      private static const BACK_BUTTON:String = "back_button";
      
      private static const SUMMARY_CONTAINER:String = "summary_container";
      
      private static const UNLAWFUL_MESSAGE_CONTENT:String = "unlawful_message_content";
      
      private static const HELP_MESSAGE:String = "help_message";
      
      private static const MESSAGE_CONTAINER_DESCRIPTION:String = "message_container_description";
      
      private static const _SafeStr_10508:String = "unlawful_message_confirm";
      
      private static const MESSAGE_NAME_INPUT:String = "help_message_name";
      
      private static const MESSAGE_EMAIL_INPUT:String = "help_message_email";
      
      private static const CONTINUE_BUTTON:String = "continue_button";
      
      private static const FIELD_MAX_CHARS:int = 253;
      
      private static const TOPIC_NAME_BULLYING:String = "bullying";
      
      private static const TOPIC_NAME_BAD_USER_NAME:String = "habbo_name";
      
      private static const DEFAULT_REPORT_MESSAGE_DESCRIPTION:String = "help.emergency.main.step.one.description";
      
      private static const UNLAWFUL_REPORT_MESSAGE_TITLE:String = "help.cfh.unlawful_activity.reason_description";
      
      private static const REQUIRES_CONTINUE_BUTTON:Array = ["users_container","message_container","chat_container"];
      
      private static const REQUIRES_USER_DATA:Array = ["reason_container","message_container","chat_container","summary_container"];
      
      private var _habboHelp:HabboHelp;
      
      private var _disposed:Boolean = false;
      
      private var _SafeStr_7021:IModalDialog;
      
      private var _SafeStr_6543:_SafeCls_5986;
      
      private var _containers:Vector.<String>;
      
      private var _SafeStr_7554:IItemListWindow;
      
      private var _SafeStr_6864:IItemListWindow;
      
      private var _SafeStr_7586:IItemListWindow;
      
      private var _SafeStr_9738:_SafeCls_5986;
      
      private var _SafeStr_9089:_SafeCls_5986;
      
      private var _SafeStr_9250:_SafeCls_5986;
      
      private var _SafeStr_7223:String = "start_container";
      
      private var _SafeStr_6986:_SafeCls_2119;
      
      private var _SafeStr_8243:String;
      
      private var _SafeStr_2512:String;
      
      private var _reportedUserName:String;
      
      private var _SafeStr_7137:int = -1;
      
      private var _SafeStr_9471:Boolean = false;
      
      private var _SafeStr_8724:Array = ["unlawful_activity"];
      
      public function TopicsFlowHelpController(param1:HabboHelp)
      {
         super();
         _habboHelp = param1;
         _containers = new Vector.<String>(0);
         _containers.push("start_container","help_container","users_container","user","reason_container","message_container","chat_container","back_button","summary_container");
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         closeWindow();
         _habboHelp = null;
         _disposed = true;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function openReportingUserName() : void
      {
         _SafeStr_9471 = true;
         showReportingDialog(-1,false);
         _SafeStr_6986 = getTopic("habbo_name");
         _SafeStr_6543.findChildByName("message_phase_title").caption = _habboHelp.localization.getLocalization("generic.reason") + " " + _habboHelp.localization.getLocalization("help.cfh.topic." + _SafeStr_6986.id);
         showContainer("message_container");
      }
      
      public function openReportingChatLineSelection() : void
      {
         showReportingDialog(-1,true);
         if(!userChatLinesAvailable())
         {
            return;
         }
         showContainer("chat_container");
         populateChatMessage();
      }
      
      public function openReportingContentReasonCategory(param1:int) : Boolean
      {
         showReportingDialog(param1,false);
         var _loc2_:Boolean = showReasons(param1);
         if(!_loc2_)
         {
            closeWindow();
         }
         return _loc2_;
      }
      
      public function openReportingIMSelection() : void
      {
         showReportingDialog(3,false);
         showContainer("chat_container");
         populateInstantMessages();
         if(_SafeStr_7586.numListItems == 0)
         {
            _habboHelp.windowManager.alertWithModal("${generic.alert.title}","${help.cfh.error.no_user_data}",0,null);
            closeWindow();
         }
      }
      
      private function showReportingDialog(param1:int, param2:Boolean) : void
      {
         _SafeStr_7137 = param1;
         if(_SafeStr_7021 == null)
         {
            openWindow();
         }
         _SafeStr_6543.findChildByName("change_user").visible = param2;
      }
      
      private function openWindow() : void
      {
         if(_SafeStr_7021 == null && !disposed)
         {
            _SafeStr_7021 = _habboHelp.getModalXmlWindow("topics_flow_help");
            _SafeStr_7021.rootWindow.procedure = windowEventProcedure;
            _SafeStr_6543 = _SafeStr_7021.rootWindow as _SafeCls_5986;
            _SafeStr_7554 = _SafeStr_6543.findChildByName("user_list") as IItemListWindow;
            _SafeStr_6864 = _SafeStr_6543.findChildByName("reason_list") as IItemListWindow;
            _SafeStr_7586 = _SafeStr_6543.findChildByName("chat_list") as IItemListWindow;
            _SafeStr_9738 = _SafeStr_7554.getListItemAt(0) as _SafeCls_5986;
            _SafeStr_9089 = _SafeStr_6864.getListItemAt(0) as _SafeCls_5986;
            _SafeStr_9250 = _SafeStr_7586.getListItemAt(0) as _SafeCls_5986;
            _SafeStr_7554.removeListItems();
            _SafeStr_6864.removeListItems();
            _SafeStr_7586.removeListItems();
            IIlluminaInputWidget(_SafeCls_6062(_SafeStr_6543.findChildByName("help_message")).widget).maxChars = 253;
            if(!_habboHelp.getBoolean("my.reports.status.enabled"))
            {
               _SafeStr_7021.rootWindow.findChildByName("reports_status_bitmap").visible = false;
               _SafeStr_7021.rootWindow.findChildByName("reports_status").visible = false;
            }
            deselectChatEntries();
         }
      }
      
      public function closeWindow() : void
      {
         if(_SafeStr_7021 != null)
         {
            _SafeStr_7021.dispose();
            _SafeStr_7021 = null;
         }
         _SafeStr_7223 = "start_container";
      }
      
      public function toggleWindow() : void
      {
         if(_SafeStr_7021 == null)
         {
            _SafeStr_7137 = -1;
            openWindow();
            showContainer("start_container");
         }
         else
         {
            closeWindow();
         }
      }
      
      private function showContainer(param1:String) : void
      {
         for each(var _loc2_ in _containers)
         {
            _SafeStr_6543.findChildByName(_loc2_).visible = false;
         }
         _SafeStr_6543.findChildByName("continue_button").visible = REQUIRES_CONTINUE_BUTTON.indexOf(param1) > -1;
         _SafeStr_6543.findChildByName("user").visible = REQUIRES_USER_DATA.indexOf(param1) > -1;
         _SafeStr_7223 = param1;
         updateBackButtonVisibility();
         _SafeStr_6543.findChildByName(param1).visible = true;
         if(param1 == "message_container")
         {
            var _loc3_:* = _SafeStr_8724.indexOf(_SafeStr_8243) > -1;
            _SafeStr_6543.findChildByName("unlawful_message_content").visible = false;
            _SafeStr_6543.findChildByName("help_message").height = 220;
            _SafeStr_6543.findChildByName("message_container_description").caption = _habboHelp.localization.getLocalization("help.emergency.main.step.one.description");
         }
         if(REQUIRES_USER_DATA.indexOf(param1) > -1)
         {
            updateUserData();
         }
      }
      
      private function updateBackButtonVisibility() : void
      {
         var _loc1_:* = true;
         if(_SafeStr_7223 == "start_container")
         {
            _loc1_ = false;
         }
         else if(_SafeStr_7137 == 3)
         {
            _loc1_ = _SafeStr_7223 != "chat_container";
         }
         else if(_SafeStr_7137 > -1)
         {
            _loc1_ = _SafeStr_7223 != "reason_container";
         }
         else if(_SafeStr_9471)
         {
            _loc1_ = _SafeStr_7223 != "message_container";
         }
         _SafeStr_6543.findChildByName("back_button").visible = _loc1_;
      }
      
      private function verifyUserSelected() : Boolean
      {
         if(_habboHelp.reportedUserId == -1)
         {
            _habboHelp.windowManager.alertWithModal("${generic.alert.title}","${guide.bully.request.usermissing}",0,null);
            return false;
         }
         return true;
      }
      
      private function verifyMessage() : Boolean
      {
         if(_SafeStr_8724.indexOf(_SafeStr_8243) > -1)
         {
            if(!(_SafeStr_6543.findChildByName("unlawful_message_confirm") as _SafeCls_6016).isSelected || IIlluminaInputWidget(_SafeCls_6062(_SafeStr_6543.findChildByName("help_message_name")).widget).message == "" || IIlluminaInputWidget(_SafeCls_6062(_SafeStr_6543.findChildByName("help_message_email")).widget).message == "")
            {
               _habboHelp.windowManager.alertWithModal("${generic.alert.title}","${help.emergency.main.step.one.description}",0,null);
               return false;
            }
         }
         _SafeStr_2512 = IIlluminaInputWidget(_SafeCls_6062(_SafeStr_6543.findChildByName("help_message")).widget).message;
         if(_SafeStr_2512 == null || _SafeStr_2512 == "")
         {
            _habboHelp.windowManager.alertWithModal("${generic.alert.title}","${help.cfh.error.nomsg}",0,null);
            return false;
         }
         if(_SafeStr_2512.length < _habboHelp.getInteger("help.cfh.length.minimum",15))
         {
            _habboHelp.windowManager.alertWithModal("${generic.alert.title}","${help.cfh.error.msgtooshort}",0,null);
            return false;
         }
         return true;
      }
      
      private function verifySelectedChatLines() : Boolean
      {
         var _loc1_:Array = _habboHelp.callForHelpManager.chatReportController.collectSelectedEntries(_SafeStr_7137,_habboHelp.reportedUserId);
         if(_loc1_ == null || _loc1_.length == 0)
         {
            _habboHelp.windowManager.alertWithModal("${generic.alert.title}","${help.cfh.error.chatmissing}",0,null);
            return false;
         }
         return true;
      }
      
      private function windowEventProcedure(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(disposed || param1.type != "WME_CLICK")
         {
            return;
         }
         switch(param2.name)
         {
            case "header_button_close":
               closeWindow();
               break;
            case "back_button":
               switch(_SafeStr_7223)
               {
                  case "reason_container":
                     showContainer("chat_container");
                     break;
                  case "topic_container":
                  case "message_container":
                     showContainer("reason_container");
                     populateReasons();
                     break;
                  case "chat_container":
                     if(populateUsers())
                     {
                        showContainer("users_container");
                        break;
                     }
                     showContainer("start_container");
                     break;
                  case "summary_container":
                     showContainer("message_container");
                     break;
                  default:
                     showContainer("start_container");
               }
               break;
            case "continue_button":
               switch(_SafeStr_7223)
               {
                  case "users_container":
                     if(verifyUserSelected())
                     {
                        showContainer("chat_container");
                        populateChatMessage();
                     }
                     break;
                  case "message_container":
                     if(verifyMessage())
                     {
                        showContainer("summary_container");
                     }
                     break;
                  case "chat_container":
                     if(verifySelectedChatLines())
                     {
                        showContainer("reason_container");
                        populateReasons();
                     }
                     break;
                  default:
                     showContainer("start_container");
               }
               break;
            case "button_habbo_help":
               showContainer("help_container");
               break;
            case "button_user_report":
            case "change_user":
               if(populateUsers())
               {
                  showContainer("users_container");
                  break;
               }
               _habboHelp.windowManager.alertWithModal("${generic.alert.title}","${help.cfh.error.nochathistory}",0,null);
               break;
            case "button_account":
               HabboWebTools.openWebPage(_habboHelp.getProperty("zendesk.url"),"habboMain");
               _habboHelp.trackGoogle("helpWindow","click_selfHelp");
               closeWindow();
               break;
            case "tour_button":
               _habboHelp.guideHelpManager.createHelpRequest(_habboHelp.newIdentity ? 0 : 2);
               _habboHelp.trackGoogle("helpWindow","click_userTour");
               closeWindow();
               break;
            case "bully_button":
               closeWindow();
               _habboHelp.toggleNewHelpWindow();
               _habboHelp.trackGoogle("helpWindow","click_reportBully");
               break;
            case "instructions_button":
               _habboHelp.guideHelpManager.createHelpRequest(1);
               _habboHelp.trackGoogle("helpWindow","click_instructions");
               closeWindow();
               break;
            case "safetybooklet_link":
               _habboHelp.showSafetyBooklet();
               _habboHelp.trackGoogle("helpWindow","click_showSafetyBooklet");
               closeWindow();
               break;
            case "habboway_link":
               if(_habboHelp.getBoolean("habboway.enabled"))
               {
                  _habboHelp.showHabboWay();
               }
               else
               {
                  HabboWebTools.openWebPage(_habboHelp.getProperty("habboway.url"),"habboMain");
               }
               _habboHelp.trackGoogle("helpWindow","click_habboWay");
               closeWindow();
               break;
            case "faq_link":
               _habboHelp.openCfhFaq();
               break;
            case "sanction_info_link":
               _habboHelp.requestSanctionInfo(false);
               closeWindow();
               break;
            case "reports_status":
               _habboHelp.requestReportsStatus();
               closeWindow();
               break;
            case "submit_button":
               if(_SafeStr_6986)
               {
                  submitCallForHelp(true);
                  closeWindow();
                  break;
               }
               _habboHelp.windowManager.alertWithModal("${generic.alert.title}","${help.cfh.error.notopic}",0,null);
         }
      }
      
      public function submitCallForHelp(param1:Boolean) : void
      {
         if(!_SafeStr_2512 || !_SafeStr_6986 || !_habboHelp)
         {
            return;
         }
         var _loc2_:String = "";
         var _loc3_:String = "";
         if(_SafeStr_8724.indexOf(_SafeStr_8243) > -1)
         {
            _loc2_ = IIlluminaInputWidget(_SafeCls_6062(_SafeStr_6543.findChildByName("help_message_name")).widget).message;
            _loc3_ = IIlluminaInputWidget(_SafeCls_6062(_SafeStr_6543.findChildByName("help_message_email")).widget).message;
         }
         _habboHelp.ignoreAndUnfriendReportedUser();
         switch(_SafeStr_7137 - 3)
         {
            case 0:
               _habboHelp.sendMessage(new _SafeCls_834(_SafeStr_2512,_SafeStr_6986.id,_habboHelp.reportedUserId,_habboHelp.callForHelpManager.chatReportController.collectSelectedEntries(3,_habboHelp.reportedUserId),_loc2_,_loc3_));
               break;
            case 1:
               _habboHelp.sendMessage(new _SafeCls_498(_SafeStr_2512,_SafeStr_6986.id,-1,_habboHelp.reportedRoomId,[],_loc2_,_loc3_));
               break;
            case 4:
               _habboHelp.sendMessage(new _SafeCls_509(_habboHelp.callForHelpManager.reportedGroupId,_habboHelp.callForHelpManager.reportedThreadId,_SafeStr_6986.id,_SafeStr_2512,_loc2_,_loc3_));
               break;
            case 5:
               _habboHelp.sendMessage(new _SafeCls_537(_habboHelp.callForHelpManager.reportedGroupId,_habboHelp.callForHelpManager.reportedThreadId,_habboHelp.callForHelpManager.reportedMessageId,_SafeStr_6986.id,_SafeStr_2512,_loc2_,_loc3_));
               break;
            case 6:
               _habboHelp.sendMessage(new _SafeCls_634(_habboHelp.reportedExtraDataId,_habboHelp.reportedRoomId,_habboHelp.reportedUserId,_SafeStr_6986.id,_habboHelp.reportedRoomObjectId,_loc2_,_loc3_));
               break;
            default:
               if(param1 && _SafeStr_6986.name == "bullying" && _habboHelp.getBoolean("guides.enabled") && _habboHelp.guardiansEnabled)
               {
                  _habboHelp.sendMessage(new _SafeCls_422(_habboHelp.reportedUserId,_habboHelp.reportedRoomId));
                  break;
               }
               _habboHelp.sendMessage(new _SafeCls_498(_SafeStr_2512,_SafeStr_6986.id,_habboHelp.reportedUserId,_habboHelp.reportedRoomId,_habboHelp.callForHelpManager.chatReportController.collectSelectedEntries(1,-1),_loc2_,_loc3_));
         }
      }
      
      private function populateUsers() : Boolean
      {
         var _loc5_:* = undefined;
         var _loc1_:_SafeCls_5986 = null;
         var _loc2_:* = false;
         _SafeStr_7554.removeListItems();
         var _loc3_:int = 0;
         var _loc6_:Boolean = false;
         for each(var _loc4_ in _habboHelp.userRegistry.getRegistry())
         {
            _loc5_ = _habboHelp.chatRegistry.getItemsByUser(_loc4_.userId);
            if(_loc5_.length != 0)
            {
               _loc1_ = _SafeStr_9738.clone() as _SafeCls_5986;
               _loc2_ = _loc4_.userId == _habboHelp.reportedUserId;
               _loc1_.name = _loc4_.userId.toString();
               _loc1_.findChildByName("user_bg").blend = _loc2_ ? 1 : 0;
               _loc1_.procedure = onUserSelectEvent;
               _loc1_.findChildByName("user_name").caption = _loc4_.userName;
               _loc1_.findChildByName("room_name").id = _loc4_.roomId;
               if(_loc2_)
               {
                  _habboHelp.reportedRoomId = _loc4_.roomId;
               }
               _loc1_.findChildByName("room_name").caption = _loc4_.roomName != "" ? _habboHelp.localization.getLocalizationWithParams("help.emergency.main.step.two.room.name","","room_name",_loc4_.roomName) : "";
               _SafeCls_6167(_SafeCls_6062(_loc1_.findChildByName("user_avatar")).widget).figure = _loc4_.figure;
               _SafeStr_7554.addListItemAt(_loc1_,_loc3_);
               if(_loc2_)
               {
                  _loc3_ = 1;
                  _loc6_ = true;
               }
            }
         }
         if(!_loc6_)
         {
            _habboHelp.reportedUserId = -1;
            _habboHelp.reportedRoomId = -1;
         }
         return _SafeStr_7554.numListItems > 0;
      }
      
      private function refreshUserList() : void
      {
         var _loc2_:int = 0;
         var _loc1_:_SafeCls_5986 = null;
         _loc2_ = 0;
         while(_loc2_ < _SafeStr_7554.numListItems)
         {
            _loc1_ = _SafeCls_5986(_SafeStr_7554.getListItemAt(_loc2_));
            _loc1_.findChildByName("user_bg").blend = int(_loc1_.name) == _habboHelp.reportedUserId ? 1 : 0;
            _loc2_++;
         }
      }
      
      private function onUserSelectEvent(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type == "WME_CLICK")
         {
            selectUserToReport(param2 as _SafeCls_5986);
         }
      }
      
      private function selectUserToReport(param1:_SafeCls_5986) : void
      {
         var _loc2_:int = int(param1.name);
         _habboHelp.reportedUserId = _loc2_;
         _habboHelp.reportedRoomId = param1.findChildByName("room_name").id;
         refreshUserList();
      }
      
      private function populateRoomReportButton() : void
      {
         _SafeStr_6864.destroyListItems();
         var _loc3_:int = int(_SafeStr_6864.height);
         _SafeStr_6864.height = 0;
         _SafeStr_6864.height = _loc3_;
         var _loc4_:_SafeCls_5986 = _SafeStr_9089.clone() as _SafeCls_5986;
         _habboHelp.localization.registerParameter("help.cfh.topic." + 34,"name",_reportedUserName);
         var _loc1_:ITextWindow = _loc4_.findChildByName("name") as ITextWindow;
         _loc1_.caption = "${help.cfh.topic." + 34 + "}";
         if(_loc1_.height < _loc1_.textHeight)
         {
            _loc1_.height = _loc1_.textHeight + 5;
         }
         if(_loc4_.height < _loc1_.height + _loc1_.y * 2 + 5)
         {
            _loc4_.height = _loc1_.height + _loc1_.y * 2 + 5;
         }
         _loc4_.name = "inappropiate_room_group_event";
         _loc4_.addEventListener("WME_CLICK",onReportTopic);
         _SafeStr_6864.addListItem(_loc4_);
         _SafeStr_8243 = "room_report";
      }
      
      private function populateReasons() : void
      {
         var _loc1_:_SafeCls_5986 = null;
         _SafeStr_6864.destroyListItems();
         for each(var _loc2_ in _habboHelp.callForHelpCategories)
         {
            _loc1_ = _SafeStr_9089.clone() as _SafeCls_5986;
            _loc1_.findChildByName("name").caption = "${help.cfh.reason." + _loc2_.name + "}";
            _loc1_.name = _loc2_.name;
            _loc1_.addEventListener("WME_CLICK",populateTopicsEvent);
            _SafeStr_6864.addListItem(_loc1_);
         }
      }
      
      private function populateTopicsEvent(param1:_SafeCls_5966) : void
      {
         var _loc2_:_SafeCls_5959 = param1.target;
         populateTopics(_loc2_.name);
         _SafeStr_8243 = _loc2_.name;
      }
      
      private function populateTopics(param1:String) : Boolean
      {
         var _loc5_:* = undefined;
         var _loc3_:int = 0;
         var _loc4_:_SafeCls_5986 = null;
         var _loc2_:ITextWindow = null;
         for each(var _loc7_ in _habboHelp.callForHelpCategories)
         {
            if(_loc7_.name == param1)
            {
               _loc5_ = _loc7_.topics;
               break;
            }
         }
         if(_loc5_ && _loc5_.length > 0)
         {
            _SafeStr_6864.destroyListItems();
            _loc3_ = int(_SafeStr_6864.height);
            _SafeStr_6864.height = 0;
            _SafeStr_6864.height = _loc3_;
            for each(var _loc6_ in _loc5_)
            {
               _loc4_ = _SafeStr_9089.clone() as _SafeCls_5986;
               _habboHelp.localization.registerParameter("help.cfh.topic." + _loc6_.id,"name",_reportedUserName);
               _loc2_ = _loc4_.findChildByName("name") as ITextWindow;
               _loc2_.caption = "${help.cfh.topic." + _loc6_.id + "}";
               if(_loc2_.height < _loc2_.textHeight)
               {
                  _loc2_.height = _loc2_.textHeight + 5;
               }
               if(_loc4_.height < _loc2_.height + _loc2_.y * 2 + 5)
               {
                  _loc4_.height = _loc2_.height + _loc2_.y * 2 + 5;
               }
               _loc4_.name = _loc6_.name;
               _loc4_.addEventListener("WME_CLICK",onReportTopic);
               _SafeStr_6864.addListItem(_loc4_);
            }
            _SafeStr_7223 = "topic_container";
            updateBackButtonVisibility();
            return true;
         }
         return false;
      }
      
      private function populateChatMessage() : void
      {
         var _loc1_:_SafeCls_5986 = null;
         var _loc2_:ITextLinkWindow = null;
         var _loc3_:_SafeCls_6016 = null;
         _SafeStr_7586.removeListItems();
         _habboHelp.chatRegistry.holdPurges = true;
         var _loc4_:Vector.<ChatRegistryItem> = _habboHelp.reportedUserId > 0 ? _habboHelp.chatRegistry.getItemsByUser(_habboHelp.reportedUserId) : _habboHelp.chatRegistry.getItems();
         _SafeCls_48.log("Found chat items: " + _loc4_.length + " from user:" + _habboHelp.reportedUserId);
         for each(var _loc5_ in _loc4_)
         {
            if(_loc5_.userId != _habboHelp.ownUserId)
            {
               _loc1_ = _SafeStr_9250.clone() as _SafeCls_5986;
               _loc2_ = _loc1_.findChildByName("chat_text") as ITextLinkWindow;
               _loc2_.caption = _loc5_.text;
               if(_loc2_.height < _loc2_.textHeight)
               {
                  _loc2_.height = _loc2_.textHeight + 5;
               }
               if(_loc1_.height < _loc2_.height + _loc2_.y * 2)
               {
                  _loc1_.height = _loc2_.height + _loc2_.y * 2;
               }
               _loc1_.id = _loc5_.index;
               _loc1_.procedure = onChatEntryEvent;
               _loc3_ = _loc1_.findChildByName("chat_check") as _SafeCls_6016;
               _loc3_.isSelected = _loc5_.selected;
               _SafeStr_7586.addListItem(_loc1_);
            }
         }
      }
      
      private function deselectChatEntries() : void
      {
         for each(var _loc2_ in _habboHelp.instantMessageRegistry.getItems())
         {
            for each(var _loc3_ in _loc2_)
            {
               _loc3_.selected = false;
            }
         }
         for each(var _loc1_ in _habboHelp.chatRegistry.getItems())
         {
            _loc1_.selected = false;
         }
      }
      
      private function onChatEntryEvent(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         var _loc3_:int = 0;
         var _loc4_:_SafeCls_6016 = null;
         var _loc5_:ChatRegistryItem = null;
         if(param1.type == "WME_CLICK")
         {
            _loc3_ = param2.id;
            if(param2 is ITextLinkWindow)
            {
               _loc3_ = param2.parent.id;
               _loc4_ = (param2.parent as _SafeCls_5986).findChildByName("chat_check") as _SafeCls_6016;
            }
            if(param2 is _SafeCls_6016)
            {
               _loc3_ = param2.parent.id;
               _loc4_ = param2 as _SafeCls_6016;
            }
            _loc5_ = _habboHelp.chatRegistry.getItem(_loc3_);
            if(!_loc5_)
            {
               return;
            }
            if(!_loc5_.selected && _loc5_.roomId != _habboHelp.reportedRoomId)
            {
               _habboHelp.reportedRoomId = _loc5_.roomId;
            }
            _loc5_.selected = !_loc5_.selected;
            _loc4_.isSelected = _loc5_.selected;
         }
      }
      
      private function populateInstantMessages() : void
      {
         var _loc1_:_SafeCls_5986 = null;
         var _loc2_:_SafeCls_6016 = null;
         _SafeStr_7586.removeListItems();
         _habboHelp.instantMessageRegistry.holdPurges = true;
         var _loc3_:Vector.<InstantMessageRegistryItem> = _habboHelp.instantMessageRegistry.getItemsByUser(_habboHelp.reportedUserId);
         for each(var _loc4_ in _loc3_)
         {
            _loc1_ = _SafeStr_9250.clone() as _SafeCls_5986;
            _loc1_.findChildByName("chat_text").caption = _loc4_.text;
            _loc1_.id = _loc4_.index;
            _loc1_.procedure = onInstantMessageEntryEvent;
            _loc2_ = _loc1_.findChildByName("chat_check") as _SafeCls_6016;
            _loc2_.isSelected = _loc4_.selected;
            _SafeStr_7586.addListItem(_loc1_);
         }
      }
      
      private function onInstantMessageEntryEvent(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         var _loc3_:int = 0;
         var _loc4_:_SafeCls_6016 = null;
         var _loc5_:InstantMessageRegistryItem = null;
         if(param1.type == "WME_CLICK")
         {
            _loc3_ = param2.id;
            if(param2 is ITextLinkWindow)
            {
               _loc3_ = param2.parent.id;
               _loc4_ = (param2.parent as _SafeCls_5986).findChildByName("chat_check") as _SafeCls_6016;
            }
            else if(param2 is _SafeCls_6016)
            {
               _loc3_ = param2.parent.id;
               _loc4_ = param2 as _SafeCls_6016;
            }
            _loc5_ = _habboHelp.instantMessageRegistry.getItem(_habboHelp.reportedUserId,_loc3_);
            if(_loc5_)
            {
               _loc5_.selected = !_loc5_.selected;
               _loc4_.isSelected = _loc5_.selected;
            }
         }
      }
      
      private function onReportTopic(param1:_SafeCls_5966 = null) : void
      {
         if(_SafeStr_7021 == null)
         {
            openWindow();
         }
         _SafeStr_6986 = getTopic(param1.target.name);
         showContainer("message_container");
      }
      
      private function isNotNeededToSelectUser() : Boolean
      {
         return _SafeStr_7137 == 4 || _SafeStr_7137 == 7 || _SafeStr_7137 == 8;
      }
      
      private function showReasons(param1:int) : Boolean
      {
         if(isNotNeededToSelectUser() || verifyUserSelected())
         {
            showContainer("reason_container");
            if(param1 == 4)
            {
               populateRoomReportButton();
            }
            else
            {
               populateReasons();
            }
            return true;
         }
         return false;
      }
      
      private function userChatLinesAvailable() : Boolean
      {
         populateUsers();
         if(_habboHelp.reportedUserId <= 0)
         {
            _habboHelp.windowManager.alertWithModal("${generic.alert.title}","${help.cfh.error.no_user_data}",0,null);
            closeWindow();
            return false;
         }
         return true;
      }
      
      private function getTopic(param1:String) : _SafeCls_2119
      {
         for each(var _loc3_ in _habboHelp.callForHelpCategories)
         {
            for each(var _loc2_ in _loc3_.topics)
            {
               if(_loc2_.name == param1)
               {
                  return _loc2_;
               }
            }
         }
         return null;
      }
      
      private function updateUserData() : void
      {
         var _loc1_:UserRegistryItem = null;
         switch(_SafeStr_7137 - 4)
         {
            case 0:
               _SafeStr_6543.findChildByName("reported_user_avatar").visible = false;
               _SafeStr_6543.findChildByName("user_info_title").visible = false;
               _SafeStr_6543.findChildByName("reported_user_name").caption = _habboHelp.callForHelpManager.reportedRoomName;
               break;
            case 3:
            case 4:
               _SafeStr_6543.findChildByName("reported_user_avatar").visible = false;
               _SafeStr_6543.findChildByName("user_info_title").visible = false;
               _SafeStr_6543.findChildByName("reported_user_name").visible = false;
               break;
            default:
               if(_habboHelp.reportedUserId > 0)
               {
                  _loc1_ = _habboHelp.userRegistry.getEntry(_habboHelp.reportedUserId);
                  if(_loc1_)
                  {
                     _reportedUserName = _loc1_.userName;
                     _SafeCls_6167(_SafeCls_6062(_SafeStr_6543.findChildByName("reported_user_avatar")).widget).figure = _loc1_.figure;
                  }
                  else
                  {
                     _SafeStr_6543.findChildByName("reported_user_avatar").visible = false;
                     _reportedUserName = _habboHelp.reportedUserName;
                  }
                  _SafeStr_6543.findChildByName("reported_user_name").caption = _reportedUserName;
               }
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_48 = "_-G2a"
 * @identifier _SafeCls_422 = "_-j1L"
 * @identifier _SafeCls_498 = "_-F1k"
 * @identifier _SafeCls_509 = "_-H25"
 * @identifier _SafeCls_537 = "_-5J"
 * @identifier _SafeCls_634 = "_-z1S"
 * @identifier _SafeCls_834 = "_-31A"
 * @identifier _SafeCls_2072 = "_-fv"
 * @identifier _SafeCls_2119 = "_-H11"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6016 = "_-U1v"
 * @identifier _SafeCls_6062 = "_-I1g"
 * @identifier _SafeCls_6167 = "_-AY"
 * @identifier _SafePkg_253 = "_-92W"
 * @identifier _SafePkg_374 = "_-xz"
 * @identifier _SafeStr_2512 = "_-zR"
 * @identifier _SafeStr_6543 = "_-B2W"
 * @identifier _SafeStr_6864 = "_-72C"
 * @identifier _SafeStr_6986 = "_-h2"
 * @identifier _SafeStr_7021 = "_-j1A"
 * @identifier _SafeStr_7137 = "_-Z1c"
 * @identifier _SafeStr_7223 = "_-96"
 * @identifier _SafeStr_7554 = "_-l17"
 * @identifier _SafeStr_7586 = "_-wE"
 * @identifier _SafeStr_8243 = "_-O1H"
 * @identifier _SafeStr_8724 = "_-JH"
 * @identifier _SafeStr_9089 = "_-B1s"
 * @identifier _SafeStr_9250 = "_-g1P"
 * @identifier _SafeStr_9471 = "_-L2P"
 * @identifier _SafeStr_9738 = "_-fN"
 * @identifier _SafeStr_10508 = "_-N2K"
 */
