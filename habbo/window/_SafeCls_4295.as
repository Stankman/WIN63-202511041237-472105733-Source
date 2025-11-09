package com.sulake.habbo.window
{
   import com.sulake.core.assets.IResourceManager;
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.runtime.IUnknown;
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.core.window.IInputEventTracker;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_4294;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window._SafeCls_6018;
   import com.sulake.core.window.utils._SafeCls_5964;
   import com.sulake.core.window.utils._SafeCls_6019;
   import com.sulake.habbo.window.utils.IModalDialog;
   import flash.geom.Rectangle;
   import flash.text.StyleSheet;
   
   public interface _SafeCls_4295 extends IUnknown, _SafeCls_4294
   {
      
      function createWindow(param1:String, param2:String = "", param3:uint = 0, param4:uint = 0, param5:uint = 0, param6:Rectangle = null, param7:Function = null, param8:uint = 0, param9:uint = 1, param10:String = "") : _SafeCls_5959;
      
      function removeWindow(param1:String, param2:uint = 1) : void;
      
      function getWindowByName(param1:String, param2:uint = 1) : _SafeCls_5959;
      
      function getActiveWindow(param1:uint = 1) : _SafeCls_5959;
      
      function toggleFullScreen() : void;
      
      function getWindowContext(param1:uint) : _SafeCls_6018;
      
      function alert(param1:String, param2:String, param3:uint, param4:Function) : _SafeCls_5964;
      
      function alertWithModal(param1:String, param2:String, param3:uint, param4:Function) : _SafeCls_5964;
      
      function alertWithLink(param1:String, param2:String, param3:String, param4:String, param5:uint, param6:Function) : _SafeCls_6019;
      
      function registerLocalizationParameter(param1:String, param2:String, param3:String, param4:String = "%") : void;
      
      function addMouseEventTracker(param1:IInputEventTracker) : void;
      
      function removeMouseEventTracker(param1:IInputEventTracker) : void;
      
      function createUnseenItemCounter() : _SafeCls_5986;
      
      function get resourceManager() : IResourceManager;
      
      function buildModalDialogFromXML(param1:XML) : IModalDialog;
      
      function simpleAlert(param1:String, param2:String, param3:String, param4:String = null, param5:String = null, param6:_SafeCls_58 = null, param7:String = null, param8:Function = null, param9:Function = null) : void;
      
      function get assets() : _SafeCls_55;
      
      function registerHintWindow(param1:String, param2:_SafeCls_5959, param3:int = 1) : void;
      
      function unregisterHintWindow(param1:String) : void;
      
      function showHint(param1:String, param2:Rectangle = null) : void;
      
      function hideHint() : void;
      
      function displayFloorPlanEditor() : void;
      
      function openHelpPage(param1:String) : void;
      
      function get habboPagesStyleSheet() : StyleSheet;
      
      function hideMatchingHint(param1:String) : void;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_4294 = "_-21i"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5964 = "_-H1p"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6018 = "_-kc"
 * @identifier _SafeCls_6019 = "_-J1s"
 */
