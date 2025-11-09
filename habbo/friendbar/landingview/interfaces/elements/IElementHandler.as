package com.sulake.habbo.friendbar.landingview.interfaces.elements
{
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.habbo.friendbar.landingview.HabboLandingView;
   import com.sulake.habbo.friendbar.landingview.widget.GenericWidget;
   
   public interface IElementHandler
   {
      
      function initialize(param1:HabboLandingView, param2:_SafeCls_5959, param3:Array, param4:GenericWidget) : void;
      
      function refresh() : void;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 */
