package com.sulake.core.assets
{
   import com.sulake.core._SafeCls_114;
   import com.sulake.core.runtime._SafeCls_75;
   
   public class _SafeCls_101 implements _SafeCls_75
   {
      
      private var _SafeStr_2197:Vector.<ILazyAsset> = new Vector.<ILazyAsset>();
      
      private var _SafeStr_2202:Boolean = false;
      
      private var _disposed:Boolean = false;
      
      public function _SafeCls_101()
      {
         super();
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function dispose() : void
      {
         if(!_disposed)
         {
            _SafeCls_114.instance.removeUpdateReceiver(this);
            _SafeStr_2197 = null;
            _SafeStr_2202 = false;
            _disposed = true;
         }
      }
      
      public function push(param1:ILazyAsset) : void
      {
         if(param1)
         {
            _SafeStr_2197.push(param1);
            if(!_SafeStr_2202)
            {
               _SafeCls_114.instance.registerUpdateReceiver(this,2);
               _SafeStr_2202 = true;
            }
         }
      }
      
      public function flush() : void
      {
         for each(var _loc1_ in _SafeStr_2197)
         {
            if(!_loc1_.disposed)
            {
               _loc1_.prepareLazyContent();
            }
         }
         _SafeStr_2197 = new Vector.<ILazyAsset>();
         if(_SafeStr_2202)
         {
            _SafeCls_114.instance.removeUpdateReceiver(this);
            _SafeStr_2202 = false;
         }
      }
      
      public function update(param1:uint) : void
      {
         var _loc2_:ILazyAsset = _SafeStr_2197.shift();
         if(!_loc2_)
         {
            if(_SafeStr_2202)
            {
               _SafeCls_114.instance.removeUpdateReceiver(this);
               _SafeStr_2202 = false;
            }
         }
         else if(!_loc2_.disposed)
         {
            _loc2_.prepareLazyContent();
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_75 = "_-5a"
 * @identifier _SafeCls_101 = "_-k1H"
 * @identifier _SafeCls_114 = "_-527"
 * @identifier _SafeStr_2197 = "_-M2k"
 * @identifier _SafeStr_2202 = "_-A1C"
 */
