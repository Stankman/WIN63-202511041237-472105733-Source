package com.sulake.habbo.friendbar.landingview.widget.elements
{
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.habbo.friendbar.landingview.HabboLandingView;
   import com.sulake.habbo.friendbar.landingview.interfaces.elements.IElementHandler;
   import com.sulake.habbo.friendbar.landingview.widget.GenericWidget;
   
   public class _SafeCls_6520 implements IElementHandler
   {
      
      private var _window:ITextWindow;
      
      public function _SafeCls_6520()
      {
         super();
      }
      
      public function initialize(param1:HabboLandingView, param2:_SafeCls_5959, param3:Array, param4:GenericWidget) : void
      {
         _window = param2 as ITextWindow;
         var _loc5_:String = param3[1];
         _window.caption = "${" + _loc5_ + "}";
         if(param3.length > 2)
         {
            _window.width = parseInt(param3[2]);
         }
         if(param3.length > 3 && param3[3] == "true")
         {
            _window.border = true;
         }
      }
      
      public function refresh() : void
      {
      }
      
      public function set localizationKey(param1:String) : void
      {
         _window.caption = "${" + param1 + "}";
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_6520 = "_-hd"
 */
