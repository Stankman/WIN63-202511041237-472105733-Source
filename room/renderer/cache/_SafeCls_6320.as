package com.sulake.room.renderer.cache
{
   import com.sulake.room.object.IRoomObject;
   import com.sulake.room.utils.IRoomGeometry;
   import com.sulake.room.utils.IVector3d;
   import com.sulake.room.utils.Vector3d;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_6320
   {
      
      private var _SafeStr_9596:String = "";
      
      private var _SafeStr_8749:int = -1;
      
      private var _SafeStr_9734:int = -1;
      
      private var _SafeStr_8590:Vector3d = new Vector3d();
      
      private var _SafeStr_7096:Vector3d = null;
      
      private var _SafeStr_10011:Boolean = false;
      
      public function _SafeCls_6320(param1:String)
      {
         super();
         _SafeStr_9596 = param1;
         _SafeStr_7096 = new Vector3d();
      }
      
      public function get locationChanged() : Boolean
      {
         return _SafeStr_10011;
      }
      
      public function dispose() : void
      {
         _SafeStr_7096 = null;
      }
      
      public function getScreenLocation(param1:IRoomObject, param2:IRoomGeometry) : IVector3d
      {
         var _loc3_:Number = NaN;
         if(param1 == null || param2 == null)
         {
            return null;
         }
         var _loc7_:IVector3d = param1.getLocation();
         if(param2.updateId != _SafeStr_8749 || param1.getUpdateID() != _SafeStr_9734)
         {
            _SafeStr_9734 = param1.getUpdateID();
            if(param2.updateId != _SafeStr_8749 || _loc7_.x != _SafeStr_8590.x || _loc7_.y != _SafeStr_8590.y || _loc7_.z != _SafeStr_8590.z)
            {
               _SafeStr_8749 = param2.updateId;
               _SafeStr_8590.assign(_loc7_);
               var _loc5_:Boolean = true;
            }
         }
         _SafeStr_10011 = false;
         return _SafeStr_7096;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_6320 = "_-yj"
 * @identifier _SafeStr_7096 = "_-i1o"
 * @identifier _SafeStr_8590 = "_-X12"
 * @identifier _SafeStr_8749 = "_-Z1D"
 * @identifier _SafeStr_9596 = "_-j1x"
 * @identifier _SafeStr_9734 = "_-A2F"
 * @identifier _SafeStr_10011 = "_-HV"
 */
