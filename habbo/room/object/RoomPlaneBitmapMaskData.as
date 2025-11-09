package com.sulake.habbo.room.object
{
   import com.sulake.room.utils.IVector3d;
   import com.sulake.room.utils.Vector3d;
   
   public class RoomPlaneBitmapMaskData
   {
      
      public static const MASK_CATEGORY_WINDOW:String = "window";
      
      public static const MASK_CATEGORY_HOLE:String = "hole";
      
      private var _SafeStr_2800:Vector3d = null;
      
      private var _SafeStr_2391:String = null;
      
      private var _SafeStr_2537:String = null;
      
      public function RoomPlaneBitmapMaskData(param1:String, param2:IVector3d, param3:String)
      {
         super();
         this.type = param1;
         this.loc = param2;
         this.category = param3;
      }
      
      public function get loc() : IVector3d
      {
         return _SafeStr_2800;
      }
      
      public function set loc(param1:IVector3d) : void
      {
         if(_SafeStr_2800 == null)
         {
            _SafeStr_2800 = new Vector3d();
         }
         _SafeStr_2800.assign(param1);
      }
      
      public function get type() : String
      {
         return _SafeStr_2391;
      }
      
      public function set type(param1:String) : void
      {
         _SafeStr_2391 = param1;
      }
      
      public function get category() : String
      {
         return _SafeStr_2537;
      }
      
      public function set category(param1:String) : void
      {
         _SafeStr_2537 = param1;
      }
      
      public function dispose() : void
      {
         _SafeStr_2800 = null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2391 = "_-E2f"
 * @identifier _SafeStr_2537 = "_-mx"
 * @identifier _SafeStr_2800 = "_-n1N"
 */
