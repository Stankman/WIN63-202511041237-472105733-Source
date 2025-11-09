package com.sulake.habbo.window.widgets
{
   import com.sulake.core.runtime._SafeCls_75;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components._SafeCls_6062;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.core.window.iterators.EmptyIterator;
   import com.sulake.core.window.utils.IIterator;
   import com.sulake.habbo.window.HabboWindowManagerComponent;
   import com.sulake.habbo.window.utils._SafeCls_6355;
   import flash.display.BitmapData;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.utils.getTimer;
   
   public class LimitedItemGridOverlayWidget implements ILimitedItemGridOverlayWidget, _SafeCls_75
   {
      
      public static const TYPE:String = "limited_item_overlay_grid";
      
      private const SHINE_INTERVAL_MS:uint = 10000;
      
      private const SHINE_LENGTH_MS:uint = 250;
      
      private var _disposed:Boolean = false;
      
      private var _SafeStr_6691:_SafeCls_6062;
      
      private var _windowManager:HabboWindowManagerComponent;
      
      private var _SafeStr_2622:_SafeCls_5986;
      
      private var _SafeStr_8610:BitmapData;
      
      private var _SafeStr_7406:_SafeCls_6139;
      
      private var _serialNumber:int;
      
      private var _SafeStr_7698:uint = getTimer();
      
      private var _SafeStr_8507:uint = _SafeStr_7698;
      
      private var _SafeStr_8709:Boolean = false;
      
      public function LimitedItemGridOverlayWidget(param1:_SafeCls_6062, param2:HabboWindowManagerComponent)
      {
         super();
         _SafeStr_6691 = param1;
         _windowManager = param2;
         _SafeStr_8610 = BitmapData(_windowManager.assets.getAssetByName("unique_item_label_plaque_metal").content).clone();
         _SafeStr_2622 = _SafeCls_5986(_windowManager.buildFromXML(XML(_windowManager.assets.getAssetByName("unique_item_overlay_griditem_xml").content)));
         _SafeStr_7406 = _SafeCls_6139(_SafeStr_2622.findChildByName("unique_item_overlay_plaque_background_bitmap"));
         _SafeStr_7406.bitmap = _SafeStr_8610;
         _SafeStr_6691.rootWindow = _SafeStr_2622;
      }
      
      public function dispose() : void
      {
         if(!disposed)
         {
            if(_SafeStr_8709)
            {
               _windowManager.removeUpdateReceiver(this);
            }
            if(_SafeStr_6691 != null)
            {
               _SafeStr_6691.rootWindow = null;
               _SafeStr_6691 = null;
            }
            if(_SafeStr_2622 != null)
            {
               _SafeStr_2622.dispose();
               _SafeStr_2622 = null;
            }
            _windowManager = null;
            _disposed = true;
         }
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function set serialNumber(param1:int) : void
      {
         _serialNumber = param1;
         var _loc2_:_SafeCls_6139 = _SafeCls_6139(_SafeStr_2622.findChildByName("unique_item_overlay_plaque_number_bitmap"));
         _loc2_.bitmap = _SafeCls_6355.createBitmap(_windowManager.assets,serialNumber,_loc2_.width,_loc2_.height);
      }
      
      public function set seriesSize(param1:int) : void
      {
      }
      
      public function get serialNumber() : int
      {
         return _serialNumber;
      }
      
      public function get seriesSize() : int
      {
         return 0;
      }
      
      public function get properties() : Array
      {
         return [];
      }
      
      public function set properties(param1:Array) : void
      {
      }
      
      public function get iterator() : IIterator
      {
         return EmptyIterator.INSTANCE;
      }
      
      public function get animated() : Boolean
      {
         return _SafeStr_8709;
      }
      
      public function set animated(param1:Boolean) : void
      {
         _SafeStr_8709 = param1;
         if(_SafeStr_8709)
         {
            _windowManager.registerUpdateReceiver(this,5);
         }
         else
         {
            _windowManager.removeUpdateReceiver(this);
         }
      }
      
      public function update(param1:uint) : void
      {
         var _loc2_:BitmapData = null;
         var _loc3_:Number = NaN;
         var _loc4_:int = 0;
         if(!disposed)
         {
            _SafeStr_7698 += param1;
            if(_SafeStr_7698 - _SafeStr_8507 > 10000)
            {
               _loc2_ = new BitmapData(_SafeStr_7406.width,_SafeStr_7406.height,false);
               _loc3_ = (_SafeStr_7698 - _SafeStr_8507 - 10000) / 250;
               if(_loc3_ < 1)
               {
                  _loc4_ = (_SafeStr_8610.height - _SafeStr_7406.height) * _loc3_;
                  _loc2_.copyPixels(_SafeStr_8610,new Rectangle(0,_loc4_,_SafeStr_7406.width,_SafeStr_7406.height),new Point(0,0));
                  _SafeStr_7406.bitmap = _loc2_;
               }
               else
               {
                  _SafeStr_7406.bitmap = _SafeStr_8610;
                  _SafeStr_8507 = _SafeStr_7698;
               }
            }
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_75 = "_-5a"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6062 = "_-I1g"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafeCls_6355 = "_-O21"
 * @identifier _SafeStr_2622 = "_-w1N"
 * @identifier _SafeStr_6691 = "_-f10"
 * @identifier _SafeStr_7406 = "_-bm"
 * @identifier _SafeStr_7698 = "_-A1Z"
 * @identifier _SafeStr_8507 = "_-1n"
 * @identifier _SafeStr_8610 = "_-g1N"
 * @identifier _SafeStr_8709 = "_-45"
 */
