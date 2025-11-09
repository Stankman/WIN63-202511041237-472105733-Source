package com.sulake.habbo.catalog.collectibles.tabs.subviews
{
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components._SafeCls_6062;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.habbo.avatar._SafeCls_4301;
   import com.sulake.habbo.catalog.collectibles._SafeCls_6200;
   import com.sulake.habbo.room._SafeCls_6123;
   import com.sulake.habbo.window.widgets._SafeCls_6167;
   import com.sulake.habbo.window.widgets._SafeCls_6241;
   import com.sulake.habbo.window.widgets._SafeCls_6282;
   import flash.display.BitmapData;
   
   public class CollectibleProductPreviewer implements _SafeCls_6200
   {
      
      private var _SafeStr_8031:Number;
      
      private var _SafeStr_8099:_SafeCls_6062;
      
      private var _SafeStr_8329:_SafeCls_6062;
      
      private var _SafeStr_8121:_SafeCls_6062;
      
      private var _SafeStr_7542:_SafeCls_6139;
      
      private var _SafeStr_8352:IStaticBitmapWrapperWindow;
      
      private var _SafeStr_7358:EffectPreviewer;
      
      private var _SafeStr_8487:IStaticBitmapWrapperWindow;
      
      private var _disposed:Boolean;
      
      public function CollectibleProductPreviewer(param1:_SafeCls_6139, param2:_SafeCls_6062, param3:_SafeCls_6062, param4:IStaticBitmapWrapperWindow, param5:_SafeCls_6062 = null, param6:IStaticBitmapWrapperWindow = null, param7:_SafeCls_6062 = null, param8:_SafeCls_4301 = null)
      {
         super();
         _SafeStr_8099 = param5;
         _SafeStr_8329 = param2;
         _SafeStr_8121 = param3;
         _SafeStr_7542 = param1;
         _SafeStr_8352 = param6;
         if(param7 != null && param8 != null)
         {
            _SafeStr_7358 = new EffectPreviewer(param7,param8);
         }
         _SafeStr_8487 = param4;
         clearPreviewer();
      }
      
      public function clearPreviewer() : void
      {
         _SafeStr_8031 = -1;
         if(_SafeStr_8099 != null)
         {
            _SafeStr_8099.visible = false;
         }
         if(_SafeStr_7542 != null)
         {
            _SafeStr_7542.visible = false;
         }
         if(_SafeStr_8329 != null)
         {
            _SafeStr_8329.visible = false;
         }
         if(_SafeStr_8352 != null)
         {
            _SafeStr_8352.visible = false;
         }
         if(_SafeStr_8121 != null)
         {
            _SafeStr_8121.visible = false;
         }
         if(_SafeStr_7358 != null)
         {
            _SafeStr_7358.visible = false;
         }
         if(_SafeStr_8487 != null)
         {
            _SafeStr_8487.visible = false;
         }
      }
      
      public function set imageResult(param1:_SafeCls_6123) : void
      {
         clearPreviewer();
         if(!_SafeStr_7542)
         {
            return;
         }
         if(param1 != null)
         {
            _SafeStr_8031 = param1.id;
            setPreviewImage(param1.data);
         }
      }
      
      public function set avatarResult(param1:String) : void
      {
         clearPreviewer();
         if(!_SafeStr_8099)
         {
            return;
         }
         _SafeStr_8099.visible = true;
         var _loc2_:_SafeCls_6167 = _SafeStr_8099.widget as _SafeCls_6167;
         _loc2_.figure = param1;
      }
      
      public function set badgeResult(param1:String) : void
      {
         clearPreviewer();
         if(!_SafeStr_8329)
         {
            return;
         }
         _SafeStr_8329.visible = true;
         var _loc2_:_SafeCls_6241 = _SafeStr_8329.widget as _SafeCls_6241;
         _loc2_.badgeId = param1;
      }
      
      public function set petResult(param1:String) : void
      {
         clearPreviewer();
         if(!_SafeStr_8121)
         {
            return;
         }
         _SafeStr_8121.visible = true;
         var _loc2_:_SafeCls_6282 = _SafeStr_8121.widget as _SafeCls_6282;
         _loc2_.figure = param1;
      }
      
      public function setEffectResult(param1:String, param2:int) : void
      {
         clearPreviewer();
         if(!_SafeStr_7358)
         {
            return;
         }
         _SafeStr_7358.visible = true;
         _SafeStr_7358.update(param1,param2);
      }
      
      public function setUnknownImage() : void
      {
         clearPreviewer();
         if(!_SafeStr_8487)
         {
            return;
         }
         _SafeStr_8487.visible = true;
      }
      
      public function setPlaceholder() : void
      {
         clearPreviewer();
         if(!_SafeStr_8352)
         {
            return;
         }
         _SafeStr_8352.visible = true;
      }
      
      private function setPreviewImage(param1:BitmapData) : void
      {
         if(_SafeStr_7542 == null)
         {
            return;
         }
         if(param1 == null)
         {
            _SafeStr_7542.visible = false;
            return;
         }
         _SafeStr_7542.bitmap = param1.clone();
         _SafeStr_7542.visible = true;
      }
      
      public function imageReady(param1:int, param2:BitmapData) : void
      {
         if(_SafeStr_8031 == param1 && _SafeStr_7542 != null)
         {
            setPreviewImage(param2);
         }
      }
      
      public function imageFailed(param1:int) : void
      {
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _disposed = true;
         if(_SafeStr_7358 != null)
         {
            _SafeStr_7358.dispose();
            _SafeStr_7358 = null;
         }
         _SafeStr_8031 = -1;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4301 = "_-82z"
 * @identifier _SafeCls_6062 = "_-I1g"
 * @identifier _SafeCls_6123 = "_-d1X"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafeCls_6167 = "_-AY"
 * @identifier _SafeCls_6200 = "_-o1r"
 * @identifier _SafeCls_6241 = "_-aM"
 * @identifier _SafeCls_6282 = "_-r1Z"
 * @identifier _SafeStr_7358 = "_-DL"
 * @identifier _SafeStr_7542 = "_-S1N"
 * @identifier _SafeStr_8031 = "_-Y1k"
 * @identifier _SafeStr_8099 = "_-Wz"
 * @identifier _SafeStr_8121 = "_-hw"
 * @identifier _SafeStr_8329 = "_-712"
 * @identifier _SafeStr_8352 = "_-E2C"
 * @identifier _SafeStr_8487 = "_-d1U"
 */
