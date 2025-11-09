package com.sulake.habbo.friendbar.view.utils
{
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window.components._SafeCls_6139;
   import flash.display.BitmapData;
   import flash.events.TimerEvent;
   import flash.geom.Point;
   import flash.utils.Timer;
   
   public class Icon implements _SafeCls_47
   {
      
      protected static const ALIGN_LEFT:int = 0;
      
      protected static const ALIGN_CENTER:int = 1;
      
      protected static const ALIGN_RIGHT:int = 2;
      
      protected static const MASK_HORIZONTAL:int = 3;
      
      protected static const ALIGN_TOP:int = 4;
      
      protected static const ALIGN_MIDDLE:int = 8;
      
      protected static const ALIGN_BOTTOM:int = 18;
      
      protected static const MASK_VERTICAL:int = 18;
      
      private var _disposed:Boolean = false;
      
      private var _SafeStr_8412:Boolean = false;
      
      protected var _SafeStr_2940:BitmapDataAsset;
      
      protected var _SafeStr_6617:_SafeCls_6139;
      
      private var _SafeStr_9066:uint = 9;
      
      protected var _SafeStr_6799:Timer;
      
      protected var _frame:int = 0;
      
      private var _point:Point = new Point();
      
      protected var _SafeStr_7797:Boolean = false;
      
      protected var _hover:Boolean = false;
      
      public function Icon()
      {
         super();
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function get disabled() : Boolean
      {
         return _SafeStr_8412;
      }
      
      protected function set image(param1:BitmapDataAsset) : void
      {
         _SafeStr_2940 = param1;
         redraw();
      }
      
      protected function get image() : BitmapDataAsset
      {
         return _SafeStr_2940;
      }
      
      protected function set canvas(param1:_SafeCls_6139) : void
      {
         _SafeStr_6617 = param1;
         redraw();
      }
      
      protected function get canvas() : _SafeCls_6139
      {
         return _SafeStr_6617;
      }
      
      protected function set alignment(param1:uint) : void
      {
         _SafeStr_9066 = param1;
         redraw();
      }
      
      protected function get alignment() : uint
      {
         return _SafeStr_9066;
      }
      
      public function dispose() : void
      {
         if(!_disposed)
         {
            toggleTimer(false,0);
            image = null;
            canvas = null;
            _disposed = true;
         }
      }
      
      public function notify(param1:Boolean) : void
      {
         _SafeStr_7797 = param1;
         if(_SafeStr_7797 && _SafeStr_8412)
         {
            enable(true);
         }
      }
      
      public function hover(param1:Boolean) : void
      {
         _hover = param1;
      }
      
      public function enable(param1:Boolean) : void
      {
         _SafeStr_8412 = !param1;
      }
      
      protected function redraw() : void
      {
         if(_SafeStr_6617 && !_SafeStr_6617.disposed)
         {
            if(!_SafeStr_6617.bitmap)
            {
               _SafeStr_6617.bitmap = new BitmapData(_SafeStr_6617.width,_SafeStr_6617.height,true,0);
            }
            else
            {
               _SafeStr_6617.bitmap.fillRect(_SafeStr_6617.bitmap.rect,0);
            }
            if(_SafeStr_2940 && !_SafeStr_2940.disposed)
            {
               var _temp_3:* = _point;
               _point.y = 0;
               _temp_3.x = 0;
               var _loc1_:BitmapData = _SafeStr_2940.content as BitmapData;
               switch((_SafeStr_9066 & 3) - 1)
               {
                  case 0:
                     _point.x = _SafeStr_6617.bitmap.width / 2 - null.width / 2;
                     break;
                  case 1:
                     _point.x = _SafeStr_6617.bitmap.width - null.width;
               }
               switch((_SafeStr_9066 & 0x12) - 8)
               {
                  case 0:
                     _point.y = _SafeStr_6617.bitmap.height / 2 - null.height / 2;
                     break;
                  case 10:
                     _point.y = _SafeStr_6617.bitmap.height - null.height;
               }
               _SafeStr_6617.bitmap.copyPixels(null,null.rect,_point);
               _SafeStr_6617.invalidate();
            }
         }
      }
      
      protected function toggleTimer(param1:Boolean, param2:int) : void
      {
         if(param1)
         {
            if(!_SafeStr_6799)
            {
               _SafeStr_6799 = new Timer(param2,0);
               _SafeStr_6799.addEventListener("timer",onTimerEvent);
               _SafeStr_6799.start();
               onTimerEvent(null);
            }
            _SafeStr_6799.delay = param2;
         }
         else
         {
            _frame = 0;
            if(_SafeStr_6799)
            {
               _SafeStr_6799.reset();
               _SafeStr_6799.removeEventListener("timer",onTimerEvent);
               _SafeStr_6799 = null;
            }
         }
      }
      
      protected function onTimerEvent(param1:TimerEvent) : void
      {
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafeStr_2940 = "_-41T"
 * @identifier _SafeStr_6617 = "_-1R"
 * @identifier _SafeStr_6799 = "_-J2T"
 * @identifier _SafeStr_7797 = "_-92h"
 * @identifier _SafeStr_8412 = "_-cI"
 * @identifier _SafeStr_9066 = "_-jj"
 */
