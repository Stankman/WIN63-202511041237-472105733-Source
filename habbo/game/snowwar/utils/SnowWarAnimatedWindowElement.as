package com.sulake.habbo.game.snowwar.utils
{
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window.components._SafeCls_6139;
   import flash.display.BitmapData;
   import flash.events.TimerEvent;
   import flash.geom.Point;
   import flash.utils.Timer;
   
   public class SnowWarAnimatedWindowElement implements _SafeCls_47
   {
      
      private var _SafeStr_7152:int;
      
      private var _SafeStr_7812:String;
      
      private var _SafeStr_6788:Array = [];
      
      private var _currentFrame:int;
      
      private var _SafeStr_6755:_SafeCls_6139;
      
      private var _SafeStr_6799:Timer;
      
      private var _disposed:Boolean = false;
      
      public function SnowWarAnimatedWindowElement(param1:_SafeCls_55, param2:_SafeCls_6139, param3:String, param4:int, param5:int = 100, param6:Boolean = false)
      {
         super();
         _SafeStr_6755 = param2;
         _SafeStr_7812 = param3;
         _SafeStr_7152 = param4;
         var _loc7_:int = 1;
         while(0 <= _SafeStr_7152)
         {
            if(param1.hasAsset(_SafeStr_7812 + 0))
            {
               _SafeStr_6788.push(param1.getAssetByName(_SafeStr_7812 + 0).content as BitmapData);
            }
            else
            {
               _SafeStr_6788.push(new BitmapData(1,1));
               _SafeCls_48.log("Missing asset for Snow War: " + _SafeStr_7812 + 0);
            }
            _loc7_++;
         }
         if(param6)
         {
            _SafeStr_7152 += param4 - 2;
            _loc7_ = param4 - 1;
         }
         update();
         _SafeStr_6799 = new Timer(param5);
         _SafeStr_6799.addEventListener("timer",onTimer);
         _SafeStr_6799.start();
      }
      
      public function dispose() : void
      {
         if(!_disposed)
         {
            _SafeStr_6799.removeEventListener("timer",onTimer);
            _SafeStr_6799.stop();
            _SafeStr_6799 = null;
            if(_SafeStr_6755 && _SafeStr_6755.bitmap)
            {
               _SafeStr_6755.bitmap.fillRect(_SafeStr_6755.bitmap.rect,0);
               _SafeStr_6755.invalidate();
            }
            _SafeStr_6755 = null;
            _disposed = true;
         }
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      private function onTimer(param1:TimerEvent) : void
      {
         update();
      }
      
      private function update() : void
      {
         _currentFrame = ++_currentFrame % _SafeStr_7152;
         if(!_SafeStr_6755.bitmap)
         {
            _SafeStr_6755.bitmap = new BitmapData(_SafeStr_6755.width,_SafeStr_6755.height);
         }
         _SafeStr_6755.bitmap.fillRect(_SafeStr_6755.bitmap.rect,0);
         var _loc2_:BitmapData = _SafeStr_6788[_currentFrame];
         var _loc1_:Point = new Point((_SafeStr_6755.width - _loc2_.width) / 2,(_SafeStr_6755.height - _loc2_.height) / 2);
         _SafeStr_6755.bitmap.copyPixels(_loc2_,_loc2_.rect,_loc1_);
         _SafeStr_6755.invalidate();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_48 = "_-G2a"
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafeStr_6755 = "_-92o"
 * @identifier _SafeStr_6788 = "_-V1k"
 * @identifier _SafeStr_6799 = "_-J2T"
 * @identifier _SafeStr_7152 = "_-9K"
 * @identifier _SafeStr_7812 = "_-62H"
 */
