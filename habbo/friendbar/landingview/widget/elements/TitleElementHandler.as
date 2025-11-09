package com.sulake.habbo.friendbar.landingview.widget.elements
{
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.habbo.friendbar.landingview.HabboLandingView;
   import com.sulake.habbo.friendbar.landingview.interfaces.elements.IElementHandler;
   import com.sulake.habbo.friendbar.landingview.interfaces.elements._SafeCls_6506;
   import com.sulake.habbo.friendbar.landingview.widget.GenericWidget;
   
   public class TitleElementHandler implements IElementHandler, _SafeCls_6506
   {
      
      private var _SafeStr_9918:Boolean = false;
      
      public function TitleElementHandler()
      {
         super();
      }
      
      public function initialize(param1:HabboLandingView, param2:_SafeCls_5959, param3:Array, param4:GenericWidget) : void
      {
         var _loc5_:_SafeCls_5986 = _SafeCls_5986(param2);
         var _loc6_:String = param3[1];
         _SafeStr_9918 = param3.length > 2 ? param3[2] == "true" : false;
         _loc5_.findChildByName("title_txt").caption = "${" + _loc6_ + "}";
         HabboLandingView.positionAfterAndStretch(_loc5_,"title_txt","hdr_line");
      }
      
      public function isFloating(param1:Boolean) : Boolean
      {
         return param1 || _SafeStr_9918;
      }
      
      public function refresh() : void
      {
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6506 = "_-D19"
 * @identifier _SafeStr_9918 = "_-UE"
 */
