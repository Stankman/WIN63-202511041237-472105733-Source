package com.sulake.core.window.components
{
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.core.window.WindowContext;
   import com.sulake.core.window.WindowController;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window.events._SafeCls_5966;
   import flash.geom.Rectangle;
   
   public class RegionController extends ContainerController implements IRegionWindow
   {
      
      protected static const KEY_TOOLTIP_CAPTION:String = "tool_tip_caption";
      
      protected static const DEF_TOOLTIP_CAPTION:String = "";
      
      protected static const KEY_TOOLTIP_DELAY:String = "tool_tip_delay";
      
      protected static const DEF_TOOLTIP_DELAY:uint = 500;
      
      protected var _SafeStr_8069:uint = 500;
      
      protected var _SafeStr_7235:String = "";
      
      protected var _SafeStr_8841:Boolean = false;
      
      private var _SafeStr_8982:Boolean = false;
      
      protected var _SafeStr_7764:_SafeCls_58;
      
      public function RegionController(param1:String, param2:uint, param3:uint, param4:uint, param5:WindowContext, param6:Rectangle, param7:_SafeCls_5959, param8:Function = null, param9:Array = null, param10:Array = null, param11:uint = 0)
      {
         param4 |= 1;
         super(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11);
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
      
      public function showToolTip(param1:IToolTipWindow) : void
      {
      }
      
      public function hideToolTip() : void
      {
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
         if(testStateFlag(32))
         {
            return 1;
         }
         if(!_SafeStr_7764)
         {
            return 0;
         }
         return _SafeStr_7764.getValue(param1);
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
 * @identifier _SafeStr_7235 = "_-C2"
 * @identifier _SafeStr_7764 = "_-U1G"
 * @identifier _SafeStr_8069 = "_-K2R"
 * @identifier _SafeStr_8841 = "_-w1p"
 * @identifier _SafeStr_8982 = "_-72s"
 */
