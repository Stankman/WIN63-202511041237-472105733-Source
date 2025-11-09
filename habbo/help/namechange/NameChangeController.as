package com.sulake.habbo.help.namechange
{
   import _SafePkg_162._SafeCls_299;
   import _SafePkg_283._SafeCls_471;
   import _SafePkg_283._SafeCls_909;
   import _SafePkg_1357._SafeCls_1583;
   import _SafePkg_1364._SafeCls_1548;
   import _SafePkg_1416._SafeCls_1420;
   import _SafePkg_1416._SafeCls_1415;
   import _SafePkg_164._SafeCls_723;
   import _SafePkg_348._SafeCls_347;
   import _SafePkg_348._SafeCls_358;
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.core.window.utils._SafeCls_5964;
   import com.sulake.habbo.help.HabboHelp;
   import com.sulake.habbo.help.INameChangeUI;
   import com.sulake.habbo.help.enum.HabboHelpTutorialEvent;
   import com.sulake.habbo.localization._SafeCls_52;
   
   public class NameChangeController implements INameChangeUI, _SafeCls_47
   {
      
      public static const NAME_CHANGE:String = "TUI_NAME_VIEW";
      
      private var _disposed:Boolean;
      
      private var _habboHelp:HabboHelp;
      
      private var _SafeStr_6812:NameChangeView;
      
      private var _ownUserName:String;
      
      private var _SafeStr_9220:int;
      
      public function NameChangeController(param1:HabboHelp)
      {
         super();
         _habboHelp = param1;
         _habboHelp.communicationManager.addHabboConnectionMessageEvent(new _SafeCls_723(onUserObject));
         _habboHelp.communicationManager.addHabboConnectionMessageEvent(new _SafeCls_299(onUserNameChange));
         _habboHelp.communicationManager.addHabboConnectionMessageEvent(new _SafeCls_909(onCheckUserNameResult));
         _habboHelp.communicationManager.addHabboConnectionMessageEvent(new _SafeCls_471(onChangeUserNameResult));
      }
      
      public function get help() : HabboHelp
      {
         return _habboHelp;
      }
      
      public function get assets() : _SafeCls_55
      {
         return _habboHelp.assets;
      }
      
      public function get localization() : _SafeCls_52
      {
         return _habboHelp.localization;
      }
      
      public function get myName() : String
      {
         return _ownUserName;
      }
      
      public function dispose() : void
      {
         if(!_disposed)
         {
            disposeView();
            if(_habboHelp)
            {
               _habboHelp = null;
            }
            _disposed = true;
         }
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function showView() : void
      {
         if(_SafeStr_6812 == null || _SafeStr_6812.disposed)
         {
            _SafeStr_6812 = new NameChangeView(this);
         }
         _SafeStr_6812.showMainView();
         prepareForTutorial();
      }
      
      public function buildXmlWindow(param1:String, param2:uint = 1) : _SafeCls_5959
      {
         if(_habboHelp.assets == null)
         {
            return null;
         }
         var _loc3_:XmlAsset = XmlAsset(_habboHelp.assets.getAssetByName(param1 + "_xml"));
         if(_loc3_ == null || _habboHelp.windowManager == null)
         {
            return null;
         }
         return _habboHelp.windowManager.buildFromXML(XML(_loc3_.content),param2);
      }
      
      private function disposeWindow(param1:_SafeCls_5966 = null) : void
      {
      }
      
      public function disposeView() : void
      {
         if(_SafeStr_6812 != null)
         {
            _SafeStr_6812.dispose();
            _SafeStr_6812 = null;
         }
         disposeWindow();
      }
      
      public function hideView() : void
      {
         if(_SafeStr_6812 != null)
         {
            _SafeStr_6812.dispose();
            _SafeStr_6812 = null;
         }
      }
      
      public function setRoomSessionStatus(param1:Boolean) : void
      {
         if(param1 == false)
         {
            disposeView();
         }
      }
      
      public function prepareForTutorial() : void
      {
         if(_habboHelp == null || _habboHelp.events == null)
         {
            return;
         }
         _habboHelp.events.dispatchEvent(new HabboHelpTutorialEvent("HHTPNUFWE_AVATAR_TUTORIAL_START"));
      }
      
      public function windowProcedure(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         var _loc3_:* = param1.type;
         if("WME_CLICK" === _loc3_)
         {
            if(param2.name == "header_button_close")
            {
               disposeView();
            }
         }
      }
      
      public function changeName(param1:String) : void
      {
         disposeWindow();
         _habboHelp.sendMessage(new _SafeCls_358(param1));
      }
      
      public function checkName(param1:String) : void
      {
         disposeWindow();
         _habboHelp.sendMessage(new _SafeCls_347(param1));
      }
      
      public function onUserNameChanged(param1:String) : void
      {
         var name:String = param1;
         if(!_habboHelp || !_habboHelp.localization || !_habboHelp.windowManager)
         {
            return;
         }
         _habboHelp.localization.registerParameter("help.tutorial.name.changed","name",name);
         _habboHelp.windowManager.alert("${generic.notice}","${help.tutorial.name.changed}",0,function(param1:_SafeCls_5964, param2:_SafeCls_5966):void
         {
            param1.dispose();
         });
      }
      
      private function onChangeUserNameResult(param1:_SafeCls_471) : void
      {
         if(param1 == null)
         {
            return;
         }
         var _loc2_:_SafeCls_1415 = param1.getParser();
         if(_loc2_ == null)
         {
            return;
         }
         if(_loc2_.resultCode == _SafeCls_471._SafeStr_3827)
         {
            onUserNameChanged(_loc2_.name);
            hideView();
         }
         else if(_SafeStr_6812)
         {
            _SafeStr_6812.setNameNotAvailableView(_loc2_.resultCode,_loc2_.name,_loc2_.nameSuggestions);
         }
      }
      
      private function onCheckUserNameResult(param1:_SafeCls_909) : void
      {
         if(!param1 || !_SafeStr_6812)
         {
            return;
         }
         var _loc2_:_SafeCls_1420 = param1.getParser();
         if(_loc2_.resultCode == _SafeCls_471._SafeStr_3827)
         {
            _SafeStr_6812.checkedName = _loc2_.name;
         }
         else
         {
            _SafeStr_6812.setNameNotAvailableView(_loc2_.resultCode,_loc2_.name,_loc2_.nameSuggestions);
         }
      }
      
      private function onUserObject(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1548 = _SafeCls_723(param1).getParser();
         _SafeStr_9220 = _loc2_.id;
         _ownUserName = _loc2_.name;
      }
      
      private function onUserNameChange(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1583 = _SafeCls_299(param1).getParser();
         if(_SafeStr_9220 == _loc2_.webId)
         {
            _ownUserName = _loc2_.newName;
         }
      }
      
      public function get ownUserName() : String
      {
         return _ownUserName;
      }
      
      public function get ownUserId() : int
      {
         return _SafeStr_9220;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_52 = "_-L2w"
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_299 = "_-OT"
 * @identifier _SafeCls_347 = "_-20"
 * @identifier _SafeCls_358 = "_-ZE"
 * @identifier _SafeCls_471 = "_-02E"
 * @identifier _SafeCls_723 = "_-51O"
 * @identifier _SafeCls_909 = "_-a1M"
 * @identifier _SafeCls_1415 = "_-p8"
 * @identifier _SafeCls_1420 = "_-U1P"
 * @identifier _SafeCls_1548 = "_-K2F"
 * @identifier _SafeCls_1583 = "_-ao"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5964 = "_-H1p"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafePkg_162 = "_-529"
 * @identifier _SafePkg_164 = "_-M1b"
 * @identifier _SafePkg_283 = "_-E2l"
 * @identifier _SafePkg_348 = "_-b1O"
 * @identifier _SafePkg_1357 = "_-HE"
 * @identifier _SafePkg_1364 = "_-K1A"
 * @identifier _SafePkg_1416 = "_-Kn"
 * @identifier _SafeStr_3827 = "_-cf"
 * @identifier _SafeStr_6812 = "_-K2Y"
 * @identifier _SafeStr_9220 = "_-41d"
 */
