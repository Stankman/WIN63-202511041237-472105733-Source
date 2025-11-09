package com.sulake.room.renderer.utils
{
   import flash.display.BitmapData;
   import flash.geom.Point;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_6456 extends BitmapData
   {
      
      private static const ZERO_POINT:Point = new Point(0,0);
      
      private var _SafeStr_7481:int = 0;
      
      private var _disposed:Boolean = false;
      
      public function _SafeCls_6456(param1:int, param2:int, param3:Boolean = true, param4:uint = 0)
      {
         super(param1,param2,param3,param4);
      }
      
      public function get referenceCount() : int
      {
         return _SafeStr_7481;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function addReference() : void
      {
         _SafeStr_7481 = _SafeStr_7481 + 1;
      }
      
      override public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         if(--_SafeStr_7481 <= 0)
         {
            super.dispose();
            _disposed = true;
         }
      }
      
      override public function clone() : BitmapData
      {
         var _loc1_:_SafeCls_6456 = null;
         try
         {
            _loc1_ = new _SafeCls_6456(width,height,true,16777215);
            _loc1_.copyPixels(this,rect,ZERO_POINT,null,null,true);
         }
         catch(e:Error)
         {
            _loc1_ = new _SafeCls_6456(1,1,true,16777215);
         }
         return _loc1_;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_6456 = "_-dg"
 * @identifier _SafeStr_7481 = "_-h1R"
 */
