package com.sulake.habbo.moderation
{
   import _SafePkg_253._SafeCls_2119;
   import _SafePkg_253._SafeCls_2072;
   import _SafePkg_1374._SafeCls_2046;
   import _SafePkg_329._SafeCls_500;
   import _SafePkg_329._SafeCls_407;
   import _SafePkg_329._SafeCls_1127;
   import _SafePkg_329._SafeCls_534;
   import _SafePkg_329._SafeCls_1305;
   import _SafePkg_329._SafeCls_328;
   import _SafePkg_329._SafeCls_371;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window.components.ITextFieldWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6144;
   import com.sulake.core.window.components._SafeCls_6138;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.core.window.utils._SafeCls_5964;
   import com.sulake.habbo.utils.StringUtil;
   
   public class ModActionCtrl implements _SafeCls_47, ITrackedWindow
   {
      
      private static var _SafeStr_6760:Array;
      
      private static var _SafeStr_8411:_SafeCls_58;
      
      private var _main:ModerationManager;
      
      private var _SafeStr_7119:int;
      
      private var _targetUserName:String;
      
      private var _SafeStr_8855:_SafeCls_2046;
      
      private var _frame:_SafeCls_6138;
      
      private var _topicDropdown:_SafeCls_6144;
      
      private var _SafeStr_8593:Array;
      
      private var _actionTypeDropdown:_SafeCls_6144;
      
      private var _SafeStr_7191:ITextFieldWindow;
      
      private var _disposed:Boolean;
      
      private var _SafeStr_8086:UserInfoCtrl;
      
      public function ModActionCtrl(param1:ModerationManager, param2:int, param3:String, param4:_SafeCls_2046, param5:UserInfoCtrl)
      {
         super();
         _main = param1;
         _SafeStr_7119 = param2;
         _targetUserName = param3;
         _SafeStr_8855 = param4;
         _SafeStr_8086 = param5;
         if(_SafeStr_6760 == null)
         {
            _SafeStr_6760 = [];
            _SafeStr_6760.push(new ModActionDefinition(1,"Alert",1,1,0));
            _SafeStr_6760.push(new ModActionDefinition(2,"Mute 1h",2,2,0));
            _SafeStr_6760.push(new ModActionDefinition(3,"Ban 18h",3,3,0));
            _SafeStr_6760.push(new ModActionDefinition(4,"Ban 7 days",3,4,0));
            _SafeStr_6760.push(new ModActionDefinition(5,"Ban 30 days (step 1)",3,5,0));
            _SafeStr_6760.push(new ModActionDefinition(7,"Ban 30 days (step 2)",3,7,0));
            _SafeStr_6760.push(new ModActionDefinition(6,"Ban 100 years",3,6,0));
            _SafeStr_6760.push(new ModActionDefinition(106,"Ban avatar-only 100 years",3,6,0));
            _SafeStr_6760.push(new ModActionDefinition(101,"Kick",4,0,0));
            _SafeStr_6760.push(new ModActionDefinition(102,"Lock trade 1 week",5,0,168));
            _SafeStr_6760.push(new ModActionDefinition(104,"Lock trade permanent",5,0,876000));
            _SafeStr_6760.push(new ModActionDefinition(105,"Message",6,0,0));
         }
         _main.issueManager.addModActionView(_SafeStr_7119,this);
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function show() : void
      {
         _frame = _SafeCls_6138(_main.getXmlWindow("modact_summary"));
         _frame.caption = "Mod action on: " + _targetUserName;
         _frame.findChildByName("custom_sanction_button").procedure = onCustomSanctionButton;
         _SafeStr_7191 = ITextFieldWindow(_frame.findChildByName("message_input"));
         _frame.findChildByName("default_sanction_button").procedure = onDefaultSanctionButton;
         _frame.findChildByName("default_sanction_button").disable();
         initializeTopicToSanctionTypeMapping();
         initializeTopicDropdown();
         initializeActionTypeDropdown();
         var _loc1_:_SafeCls_5959 = _frame.findChildByTag("close");
         _loc1_.procedure = onClose;
         _frame.visible = true;
      }
      
      public function getType() : int
      {
         return 7;
      }
      
      public function getId() : String
      {
         return _targetUserName;
      }
      
      public function getFrame() : _SafeCls_6138
      {
         return _frame;
      }
      
      private function logEvent(param1:String, param2:String = "") : void
      {
         if(_SafeStr_8086 != null)
         {
            _SafeStr_8086.logEvent(param1,param2);
         }
      }
      
      private function trackAction(param1:String) : void
      {
         if(_SafeStr_8086 != null && !_SafeStr_8086.disposed)
         {
            _SafeStr_8086.trackAction("modAction_" + param1);
         }
      }
      
      private function initializeTopicToSanctionTypeMapping() : void
      {
         if(_SafeStr_8411 == null)
         {
            _SafeStr_8411 = new _SafeCls_58();
            var _loc2_:String = _main.getProperty("cfh.topic_id.to.sanction_type_id");
         }
      }
      
      private function initializeTopicDropdown() : void
      {
         _topicDropdown = _SafeCls_6144(_frame.findChildByName("cfh_topics"));
         _topicDropdown.addEventListener("WE_SELECTED",refreshSanctionDataForSelectedTopic);
         _SafeStr_8593 = [];
         var _loc1_:Array = [];
         var _loc2_:int = 0;
         for each(var _loc4_ in _main.issueManager.getCfhTopics())
         {
            for each(var _loc3_ in _loc4_.topics)
            {
               _loc1_[_loc2_] = "${help.cfh.topic." + _loc3_.id + "}";
               _SafeStr_8593[_loc2_] = _loc3_.id;
               _loc2_++;
            }
         }
         _topicDropdown.populate(_loc1_);
      }
      
      private function refreshSanctionDataForSelectedTopic(param1:_SafeCls_5966) : void
      {
         var _loc4_:int = 0;
         var _loc5_:int = _topicDropdown.selection;
         var _loc2_:int = int(_SafeStr_8593[_loc5_]);
         var _loc3_:int = _SafeStr_8411.getValue(_loc2_);
         if(!_loc3_)
         {
            _loc3_ = _SafeStr_8411.getValue(0);
         }
         if(_loc3_)
         {
            _loc4_ = 0;
            while(_loc4_ < _SafeStr_6760.length)
            {
               if(_SafeStr_6760[_loc4_].actionId == _loc3_)
               {
                  _actionTypeDropdown.selection = _loc4_;
                  break;
               }
               _loc4_++;
            }
         }
         else
         {
            _actionTypeDropdown.selection = -1;
         }
         _main.issueManager.requestSanctionDataForAccount(_SafeStr_7119,_loc2_);
      }
      
      public function showDefaultSanction(param1:int, param2:String) : void
      {
         if(_frame == null || param1 != _SafeStr_7119)
         {
            return;
         }
         var _loc3_:ITextWindow = _frame.findChildByName("default_sanction_label") as ITextWindow;
         if(_loc3_ != null)
         {
            _loc3_.caption = param2;
         }
         _frame.findChildByName("default_sanction_button").enable();
      }
      
      private function initializeActionTypeDropdown() : void
      {
         _actionTypeDropdown = _SafeCls_6144(_frame.findChildByName("sanction_type"));
         var _loc1_:Array = [];
         for each(var _loc2_ in _SafeStr_6760)
         {
            _loc1_.push(_loc2_.name);
         }
         _actionTypeDropdown.populate(_loc1_);
      }
      
      private function onDefaultSanctionButton(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         if(_topicDropdown.selection < 0)
         {
            _main.windowManager.alert("Alert","Please select a topic.",0,onAlertClose);
            return;
         }
         _SafeCls_48.log("Giving default sanction...");
         trackAction("defaultAction");
         logEvent("action.default");
         var _loc3_:int = int(_SafeStr_8593[_topicDropdown.selection]);
         _main.connection.send(new _SafeCls_500(_SafeStr_7119,_loc3_,_SafeStr_7191.text,getIssueId()));
         dispose();
      }
      
      private function onCustomSanctionButton(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         var _loc6_:* = false;
         var _loc3_:int = 0;
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         if(_topicDropdown.selection < 0)
         {
            _main.windowManager.alert("Alert","Please select a topic.",0,onAlertClose);
            return;
         }
         if(_actionTypeDropdown.selection < 0)
         {
            _main.windowManager.alert("Alert","Please select a sanction.",0,onAlertClose);
            return;
         }
         var _loc4_:int = int(_SafeStr_8593[_topicDropdown.selection]);
         var _loc5_:ModActionDefinition;
         switch((_loc5_ = _SafeStr_6760[_actionTypeDropdown.selection]).actionType - 1)
         {
            case 0:
               if(!_main.initMsg.alertPermission)
               {
                  _main.windowManager.alert("Alert","You have insufficient permissions.",0,onAlertClose);
                  return;
               }
               trackAction("sendCaution");
               _main.connection.send(new _SafeCls_1127(_SafeStr_7119,_SafeStr_7191.text,_loc4_,getIssueId()));
               break;
            case 1:
               trackAction("mute");
               _main.connection.send(new _SafeCls_407(_SafeStr_7119,_SafeStr_7191.text,_loc4_,getIssueId()));
               break;
            case 2:
               if(!_main.initMsg.banPermission)
               {
                  _main.windowManager.alert("Alert","You have insufficient permissions.",0,onAlertClose);
                  return;
               }
               trackAction("ban");
               _loc6_ = _loc5_.actionId == 106;
               _main.connection.send(new _SafeCls_371(_SafeStr_7119,_SafeStr_7191.text,_loc4_,_loc5_.sanctionTypeId,_loc6_,getIssueId()));
               break;
            case 3:
               if(!_main.initMsg.kickPermission)
               {
                  _main.windowManager.alert("Alert","You have insufficient permissions.",0,onAlertClose);
                  return;
               }
               trackAction("kick");
               _main.connection.send(new _SafeCls_1305(_SafeStr_7119,_SafeStr_7191.text,_loc4_,getIssueId()));
               break;
            case 4:
               trackAction("trading_lock");
               _loc3_ = _loc5_.actionLengthHours * 60;
               _main.connection.send(new _SafeCls_534(_SafeStr_7119,_SafeStr_7191.text,_loc3_,_loc4_,getIssueId()));
               break;
            case 5:
               if(StringUtil.isEmpty(_SafeStr_7191.text))
               {
                  _main.windowManager.alert("Alert","Please write a message to user.",0,onAlertClose);
                  return;
               }
               trackAction("sendCaution");
               _main.connection.send(new _SafeCls_328(_SafeStr_7119,_SafeStr_7191.text,_loc4_,getIssueId()));
         }
         logEvent("action.custom","unknown");
         dispose();
      }
      
      private function onClose(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         trackAction("close");
         dispose();
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _disposed = true;
         if(_frame != null)
         {
            _frame.destroy();
            _frame = null;
         }
         _topicDropdown = null;
         _SafeStr_7191 = null;
         _main.issueManager.removeModActionView(_SafeStr_7119);
         _main = null;
      }
      
      private function onAlertClose(param1:_SafeCls_5964, param2:_SafeCls_5966) : void
      {
         param1.dispose();
      }
      
      private function getIssueId() : int
      {
         return _SafeStr_8855 != null ? _SafeStr_8855.issueId : -1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_48 = "_-G2a"
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_328 = "_-r1u"
 * @identifier _SafeCls_371 = "_-x1F"
 * @identifier _SafeCls_407 = "_-62y"
 * @identifier _SafeCls_500 = "_-31p"
 * @identifier _SafeCls_534 = "_-c1U"
 * @identifier _SafeCls_1127 = "_-E1T"
 * @identifier _SafeCls_1305 = "_-q13"
 * @identifier _SafeCls_2046 = "_-B1R"
 * @identifier _SafeCls_2072 = "_-fv"
 * @identifier _SafeCls_2119 = "_-H11"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5964 = "_-H1p"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_6138 = "_-pT"
 * @identifier _SafeCls_6144 = "_-Qo"
 * @identifier _SafePkg_253 = "_-92W"
 * @identifier _SafePkg_329 = "_-vg"
 * @identifier _SafePkg_1374 = "_-PG"
 * @identifier _SafeStr_6760 = "_-Om"
 * @identifier _SafeStr_7119 = "_-l1x"
 * @identifier _SafeStr_7191 = "_-J16"
 * @identifier _SafeStr_8086 = "_-J1T"
 * @identifier _SafeStr_8411 = "_-F1v"
 * @identifier _SafeStr_8593 = "_-tY"
 * @identifier _SafeStr_8855 = "_-jZ"
 */
