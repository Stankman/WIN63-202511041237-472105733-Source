package com.sulake.habbo.friendbar.landingview.widget.elements
{
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.habbo.friendbar.landingview.HabboLandingView;
   import com.sulake.habbo.friendbar.landingview.interfaces.elements.IElementHandler;
   import com.sulake.habbo.friendbar.landingview.widget.GenericWidget;
   
   public class _SafeCls_6539 implements IElementHandler
   {
      
      public function _SafeCls_6539()
      {
         super();
      }
      
      public function initialize(param1:HabboLandingView, param2:_SafeCls_5959, param3:Array, param4:GenericWidget) : void
      {
         var _loc5_:IStaticBitmapWrapperWindow = IStaticBitmapWrapperWindow(param2);
         var _loc6_:String = "${image.library.url}" + param3[1];
         _loc5_.assetUri = _loc6_;
         _loc5_.x = int(param3[2]);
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
 * @identifier _SafeCls_6539 = "_-I2"
 */
