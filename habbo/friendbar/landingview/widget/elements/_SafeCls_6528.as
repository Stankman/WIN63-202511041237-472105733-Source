package com.sulake.habbo.friendbar.landingview.widget.elements
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.friendbar.landingview.HabboLandingView;
   import com.sulake.habbo.friendbar.landingview.interfaces.elements.IElementHandler;
   import com.sulake.habbo.friendbar.landingview.widget.GenericWidget;
   import com.sulake.habbo.utils.HabboWebTools;
   
   public class _SafeCls_6528 implements IElementHandler, _SafeCls_47
   {
      
      private var _landingView:HabboLandingView;
      
      private var _SafeStr_2217:String;
      
      public function _SafeCls_6528()
      {
         super();
      }
      
      public function dispose() : void
      {
         _landingView = null;
      }
      
      public function get disposed() : Boolean
      {
         return _landingView == null;
      }
      
      public function initialize(param1:HabboLandingView, param2:_SafeCls_5959, param3:Array, param4:GenericWidget) : void
      {
         _landingView = param1;
         var _loc5_:String = param3[1];
         _SafeStr_2217 = param3[2];
         param2.procedure = onLink;
         _SafeCls_5986(param2).findChildByName("link_txt").caption = "${" + _loc5_ + "}";
      }
      
      private function onLink(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type == "WME_CLICK")
         {
            _landingView.windowManager.alert("${catalog.alert.external.link.title}","${catalog.alert.external.link.desc}",0,null);
            HabboWebTools.openWebPage(_SafeStr_2217);
            _landingView.tracking.trackGoogle("landingView","click_link");
         }
      }
      
      public function refresh() : void
      {
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6528 = "_-n1F"
 * @identifier _SafeStr_2217 = "_-ot"
 */
