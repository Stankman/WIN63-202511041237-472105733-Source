package com.sulake.core.window.utils
{
   import flash.display.DisplayObject;
   import flash.display.Stage;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.ui.Mouse;
   import flash.utils.Dictionary;
   
   public class MouseCursorControl
   {
      
      private static var _SafeStr_2391:uint = 0;
      
      private static var _SafeStr_6782:Stage;
      
      private static var _SafeStr_3008:Boolean = true;
      
      private static var _disposed:Boolean = false;
      
      private static var _SafeStr_8921:Boolean = true;
      
      private static var _SafeStr_6761:DisplayObject;
      
      private static var _SafeStr_9223:Dictionary = new Dictionary();
      
      public function MouseCursorControl(param1:DisplayObject)
      {
         super();
         _SafeStr_6782 = param1.stage;
      }
      
      public static function dispose() : void
      {
         if(!_disposed)
         {
            if(_SafeStr_6761)
            {
               _SafeStr_6782.removeChild(_SafeStr_6761);
               _SafeStr_6782.removeEventListener("mouseLeave",onStageMouseLeave);
               _SafeStr_6782.removeEventListener("mouseMove",onStageMouseMove);
               _SafeStr_6782.removeEventListener("mouseOver",onStageMouseMove);
               _SafeStr_6782.removeEventListener("mouseOut",onStageMouseMove);
            }
            _disposed = true;
         }
      }
      
      public static function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public static function get type() : uint
      {
         return _SafeStr_2391;
      }
      
      public static function set type(param1:uint) : void
      {
         if(_SafeStr_2391 != param1)
         {
            _SafeStr_2391 = param1;
            _SafeStr_8921 = true;
         }
      }
      
      public static function get visible() : Boolean
      {
         return _SafeStr_3008;
      }
      
      public static function set visible(param1:Boolean) : void
      {
         _SafeStr_3008 = param1;
         if(_SafeStr_3008)
         {
            if(_SafeStr_6761)
            {
               _SafeStr_6761.visible = true;
            }
            else
            {
               Mouse.show();
            }
         }
         else if(_SafeStr_6761)
         {
            _SafeStr_6761.visible = false;
         }
         else
         {
            Mouse.hide();
         }
      }
      
      public static function change() : void
      {
         var _loc1_:DisplayObject = null;
         if(_SafeStr_8921)
         {
            _loc1_ = _SafeStr_9223[_SafeStr_2391];
            if(_loc1_)
            {
               if(_SafeStr_6761)
               {
                  _SafeStr_6782.removeChild(_SafeStr_6761);
               }
               else
               {
                  _SafeStr_6782.addEventListener("mouseLeave",onStageMouseLeave);
                  _SafeStr_6782.addEventListener("mouseMove",onStageMouseMove);
                  _SafeStr_6782.addEventListener("mouseOver",onStageMouseMove);
                  _SafeStr_6782.addEventListener("mouseOut",onStageMouseMove);
                  Mouse.hide();
               }
               _SafeStr_6761 = _loc1_;
               _SafeStr_6782.addChild(_SafeStr_6761);
            }
            else
            {
               if(_SafeStr_6761)
               {
                  _SafeStr_6782.removeChild(_SafeStr_6761);
                  _SafeStr_6782.removeEventListener("mouseLeave",onStageMouseLeave);
                  _SafeStr_6782.removeEventListener("mouseMove",onStageMouseMove);
                  _SafeStr_6782.removeEventListener("mouseOver",onStageMouseMove);
                  _SafeStr_6782.removeEventListener("mouseOut",onStageMouseMove);
                  _SafeStr_6761 = null;
                  Mouse.show();
               }
               switch(_SafeStr_2391)
               {
                  case 0:
                  case 1:
                     Mouse.cursor = "auto";
                     break;
                  case 2:
                     Mouse.cursor = "button";
                     break;
                  case 5:
                  case 6:
                  case 7:
                  case 8:
                     Mouse.cursor = "hand";
                     break;
                  case 14:
                     Mouse.cursor = "ibeam";
                     break;
                  case 4294967294:
                     Mouse.cursor = "auto";
                     Mouse.hide();
               }
            }
            _SafeStr_8921 = false;
         }
      }
      
      public static function defineCustomCursorType(param1:uint, param2:DisplayObject) : void
      {
         _SafeStr_9223[param1] = param2;
      }
      
      private static function onStageMouseMove(param1:MouseEvent) : void
      {
         if(_SafeStr_6761)
         {
            _SafeStr_6761.x = param1.stageX - 2;
            _SafeStr_6761.y = param1.stageY;
            if(_SafeStr_2391 == 0)
            {
               _SafeStr_3008 = false;
               Mouse.show();
            }
            else
            {
               _SafeStr_3008 = true;
               Mouse.hide();
            }
         }
      }
      
      private static function onStageMouseLeave(param1:Event) : void
      {
         if(_SafeStr_6761 && _SafeStr_2391 != 0)
         {
            Mouse.hide();
            _SafeStr_3008 = false;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2391 = "_-E2f"
 * @identifier _SafeStr_3008 = "_-Te"
 * @identifier _SafeStr_6761 = "_-o1Y"
 * @identifier _SafeStr_6782 = "_-S1w"
 * @identifier _SafeStr_8921 = "_-M1l"
 * @identifier _SafeStr_9223 = "_-wi"
 */
