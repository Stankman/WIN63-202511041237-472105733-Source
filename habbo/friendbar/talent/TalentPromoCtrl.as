package com.sulake.habbo.friendbar.talent
{
   import _SafePkg_1405._SafeCls_1404;
   import _SafePkg_1405._SafeCls_1601;
   import _SafePkg_164._SafeCls_723;
   import _SafePkg_459._SafeCls_458;
   import _SafePkg_459._SafeCls_1225;
   import _SafePkg_523._SafeCls_522;
   import _SafePkg_523._SafeCls_1327;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_5966;
   
   public class TalentPromoCtrl implements _SafeCls_47
   {
      
      private static const BG_COLOR_LIGHT:uint = 4286084205;
      
      private static const BG_COLOR_DARK:uint = 4283781966;
      
      private var _SafeStr_2590:HabboTalent;
      
      private var _window:_SafeCls_5986;
      
      private var _SafeStr_2467:int;
      
      private var _SafeStr_2991:int;
      
      private var _SafeStr_9444:int;
      
      public function TalentPromoCtrl(param1:HabboTalent)
      {
         super();
         _SafeStr_2590 = param1;
      }
      
      public function dispose() : void
      {
         if(toolbarAttachAllowed())
         {
            _SafeStr_2590.toolbar.extensionView.detachExtension("talent_promo");
         }
         _SafeStr_2590 = null;
         if(_window)
         {
            _window.dispose();
            _window = null;
         }
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_2590 == null;
      }
      
      public function initialize() : void
      {
         if(!enabled)
         {
            return;
         }
         _SafeStr_2590.communicationManager.addHabboConnectionMessageEvent(new _SafeCls_723(onUserObject));
         _SafeStr_2590.communicationManager.addHabboConnectionMessageEvent(new _SafeCls_1327(onTalentTrackLevel));
         _SafeStr_2590.communicationManager.addHabboConnectionMessageEvent(new _SafeCls_522(onTalentLevelUp));
      }
      
      private function onUserObject(param1:_SafeCls_723) : void
      {
         _SafeStr_2590.send(new _SafeCls_458(promotedTalentTrack));
      }
      
      private function onTalentTrackLevel(param1:_SafeCls_1327) : void
      {
         var _loc2_:_SafeCls_1601 = param1.getParser();
         if(_loc2_.talentTrackName == promotedTalentTrack)
         {
            _SafeStr_2991 = _loc2_.maxLevel;
            _SafeStr_2467 = _loc2_.level;
            refresh();
         }
      }
      
      private function onTalentLevelUp(param1:_SafeCls_522) : void
      {
         var _loc2_:_SafeCls_1404 = param1.getParser();
         if(_loc2_.talentTrackName == promotedTalentTrack)
         {
            _SafeStr_2467 = _loc2_.level;
            refresh();
         }
      }
      
      private function refresh() : void
      {
         if(!enabled || maxLevelReached)
         {
            close();
            return;
         }
         prepareWindow();
         setText("title");
         _window.x = 0;
         _window.y = 0;
         if(toolbarAttachAllowed())
         {
            _SafeStr_2590.toolbar.extensionView.attachExtension("talent_promo",_window,7);
         }
      }
      
      private function setText(param1:String) : void
      {
         _window.findChildByName(param1 + "_txt").caption = "${talentpromo." + promotedTalentTrack + "." + param1 + "}";
      }
      
      private function prepareWindow() : void
      {
         if(this._window != null)
         {
            return;
         }
         _window = _SafeCls_5986(_SafeStr_2590.getXmlWindow("track_promo"));
         _window.addEventListener("WME_CLICK",onCheckProgress);
         _window.addEventListener("WME_OVER",onContainerMouseOver);
         _window.addEventListener("WME_OUT",onContainerMouseOut);
         _SafeStr_9444 = _window.height;
      }
      
      public function close() : void
      {
         if(_window != null)
         {
            if(toolbarAttachAllowed())
            {
               _SafeStr_2590.toolbar.extensionView.detachExtension("talent_promo");
            }
         }
      }
      
      private function onCheckProgress(param1:_SafeCls_5966, param2:_SafeCls_5959 = null) : void
      {
         if(param1.type == "WME_CLICK" && enabled)
         {
            _SafeStr_2590.tracking.trackTalentTrackOpen(promotedTalentTrack,"talentpromo");
            _SafeStr_2590.send(new _SafeCls_1225(promotedTalentTrack));
         }
      }
      
      private function toolbarAttachAllowed() : Boolean
      {
         return _SafeStr_2590 != null && _SafeStr_2590.toolbar != null && _SafeStr_2590.toolbar.extensionView != null && enabled;
      }
      
      private function get enabled() : Boolean
      {
         return promotedTalentTrack != "";
      }
      
      private function get promotedTalentTrack() : String
      {
         return _SafeStr_2590.getProperty("talentpromo.track");
      }
      
      private function get maxLevelReached() : Boolean
      {
         return _SafeStr_2467 >= _SafeStr_2991;
      }
      
      private function onContainerMouseOver(param1:WindowMouseEvent) : void
      {
         _window.findChildByTag("BGCOLOR").color = 4286084205;
      }
      
      private function onContainerMouseOut(param1:WindowMouseEvent) : void
      {
         _window.findChildByTag("BGCOLOR").color = 4283781966;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_458 = "_-q7"
 * @identifier _SafeCls_522 = "_-22K"
 * @identifier _SafeCls_723 = "_-51O"
 * @identifier _SafeCls_1225 = "_-y13"
 * @identifier _SafeCls_1327 = "_-317"
 * @identifier _SafeCls_1404 = "_-D2u"
 * @identifier _SafeCls_1601 = "_-k1Q"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafePkg_164 = "_-M1b"
 * @identifier _SafePkg_459 = "_-k2"
 * @identifier _SafePkg_523 = "_-y1x"
 * @identifier _SafePkg_1405 = "_-L12"
 * @identifier _SafeStr_2467 = "_-o5"
 * @identifier _SafeStr_2590 = "_-H1t"
 * @identifier _SafeStr_2991 = "_-N1G"
 * @identifier _SafeStr_9444 = "_-cg"
 */
