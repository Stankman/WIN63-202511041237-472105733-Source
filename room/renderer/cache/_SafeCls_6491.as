package com.sulake.room.renderer.cache
{
   import com.sulake.room.renderer.utils._SafeCls_6456;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_6491
   {
      
      private var _bitmapData:_SafeCls_6456 = null;
      
      private var _name:String = "";
      
      private var _SafeStr_7383:int = 0;
      
      public function _SafeCls_6491(param1:_SafeCls_6456, param2:String)
      {
         super();
         _bitmapData = param1;
         _name = param2;
         if(param1 != null)
         {
            param1.addReference();
            _SafeStr_7383 = _bitmapData.width * _bitmapData.height * 4;
         }
      }
      
      public function get bitmapData() : _SafeCls_6456
      {
         return _bitmapData;
      }
      
      public function get memUsage() : int
      {
         return _SafeStr_7383;
      }
      
      public function get useCount() : int
      {
         if(_bitmapData == null)
         {
            return 0;
         }
         return _bitmapData.referenceCount;
      }
      
      public function get name() : String
      {
         return _name;
      }
      
      public function set bitmapData(param1:_SafeCls_6456) : void
      {
         if(_bitmapData != null)
         {
            _bitmapData.dispose();
         }
         _bitmapData = param1;
         if(_bitmapData != null)
         {
            _bitmapData.addReference();
            _SafeStr_7383 = _bitmapData.width * _bitmapData.height * 4;
         }
         else
         {
            _SafeStr_7383 = 0;
         }
      }
      
      public function dispose() : void
      {
         if(_bitmapData != null)
         {
            _bitmapData.dispose();
            _bitmapData = null;
         }
         _SafeStr_7383 = 0;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_6456 = "_-dg"
 * @identifier _SafeCls_6491 = "_-N2A"
 * @identifier _SafeStr_7383 = "_-B1"
 */
