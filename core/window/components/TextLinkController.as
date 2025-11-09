package com.sulake.core.window.components
{
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.core.window.WindowContext;
   import com.sulake.core.window.WindowController;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.core.window.theme.IThemeManager;
   import flash.geom.Rectangle;
   
   public class TextLinkController extends TextController implements ITextLinkWindow
   {
      
      private var _SafeStr_8069:uint;
      
      private var _SafeStr_7235:String;
      
      private var _SafeStr_8841:Boolean;
      
      protected var _SafeStr_8982:Boolean;
      
      protected var _SafeStr_7764:_SafeCls_58;
      
      public function TextLinkController(param1:String, param2:uint, param3:uint, param4:uint, param5:WindowContext, param6:Rectangle, param7:_SafeCls_5959, param8:Function, param9:Array = null, param10:Array = null, param11:uint = 0)
      {
         var _loc12_:IThemeManager = param5.getWindowFactory().getThemeManager();
         _SafeStr_8069 = int(_loc12_.getPropertyDefaults(param3)._SafeStr_2484("tool_tip_delay").value);
         _SafeStr_7235 = String(_loc12_.getPropertyDefaults(param3)._SafeStr_2484("tool_tip_caption").value);
         _SafeStr_8841 = _loc12_.getPropertyDefaults(param3)._SafeStr_2484("tool_tip_is_dynamic").value;
         _SafeStr_8982 = _loc12_.getPropertyDefaults(param3)._SafeStr_2484("interactive_cursor_disabled").value;
         super(param1,param2,param3,(param4 | 1) & ~0x10,param5,param6,param7,param8,param9,param10,param11);
         immediateClickMode = true;
         mouseThreshold = 0;
      }
      
      override public function update(param1:WindowController, param2:_SafeCls_5966) : Boolean
      {
         var _loc3_:Boolean = super.update(param1,param2);
         if(param1 == this)
         {
            InteractiveController.processInteractiveWindowEvents(this,param2);
         }
         return _loc3_;
      }
      
      public function set mouseCursorType(param1:uint) : void
      {
      }
      
      public function get mouseCursorType() : uint
      {
         return 0;
      }
      
      public function set toolTipCaption(param1:String) : void
      {
         _SafeStr_7235 = param1 == null ? "" : param1;
      }
      
      public function get toolTipCaption() : String
      {
         return _SafeStr_7235;
      }
      
      public function set toolTipDelay(param1:uint) : void
      {
         _SafeStr_8069 = param1;
      }
      
      public function get toolTipDelay() : uint
      {
         return _SafeStr_8069;
      }
      
      public function setMouseCursorForState(param1:uint, param2:uint) : uint
      {
         if(!_SafeStr_7764)
         {
            _SafeStr_7764 = new _SafeCls_58();
         }
         var _loc3_:uint = uint(_SafeStr_7764[param1]);
         if(param2 == 0 || param2 == -1)
         {
            _SafeStr_7764.remove(param1);
         }
         else
         {
            _SafeStr_7764[param1] = param2;
         }
         return _loc3_;
      }
      
      public function getMouseCursorByState(param1:uint) : uint
      {
         if(!_SafeStr_7764)
         {
            return 0;
         }
         return _SafeStr_7764.getValue(param1);
      }
      
      public function showToolTip(param1:IToolTipWindow) : void
      {
         throw new Error("Unimplemented method!");
      }
      
      public function hideToolTip() : void
      {
         throw new Error("Unimplemented method!");
      }
      
      override public function get properties() : Array
      {
         return InteractiveController.writeInteractiveWindowProperties(this,super.properties);
      }
      
      override public function set properties(param1:Array) : void
      {
         InteractiveController.readInteractiveWindowProperties(this,param1);
         super.properties = param1;
      }
      
      public function set toolTipIsDynamic(param1:Boolean) : void
      {
         _SafeStr_8841 = param1;
      }
      
      public function get toolTipIsDynamic() : Boolean
      {
         return _SafeStr_8841;
      }
      
      public function get interactiveCursorDisabled() : Boolean
      {
         return _SafeStr_8982;
      }
      
      public function set interactiveCursorDisabled(param1:Boolean) : void
      {
         _SafeStr_8982 = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeStr_2484 = "get"
 * @identifier _SafeStr_7235 = "_-C2"
 * @identifier _SafeStr_7764 = "_-U1G"
 * @identifier _SafeStr_8069 = "_-K2R"
 * @identifier _SafeStr_8841 = "_-w1p"
 * @identifier _SafeStr_8982 = "_-72s"
 */
