package com.sulake.habbo.room.object.visualization.furniture
{
   import com.sulake.habbo.avatar._SafeCls_4301;
   import com.sulake.habbo.avatar._SafeCls_5991;
   import com.sulake.habbo.avatar._SafeCls_5992;
   import com.sulake.habbo.avatar._SafeCls_4502;
   import com.sulake.habbo.room.object.visualization.avatar.AvatarVisualizationData;
   
   public class AvatarFurnitureVisualizationData extends FurnitureVisualizationData
   {
      
      private var _SafeStr_8128:AvatarVisualizationData;
      
      public function AvatarFurnitureVisualizationData()
      {
         super();
         _SafeStr_8128 = new AvatarVisualizationData();
      }
      
      public function set avatarRenderer(param1:_SafeCls_4301) : void
      {
         _SafeStr_8128.avatarRenderer = param1;
      }
      
      override public function dispose() : void
      {
         super.dispose();
         _SafeStr_8128.dispose();
         _SafeStr_8128 = null;
      }
      
      public function getAvatar(param1:String, param2:Number, param3:String = null, param4:_SafeCls_4502 = null, param5:_SafeCls_5992 = null) : _SafeCls_5991
      {
         return _SafeStr_8128.getAvatar(param1,param2,param3,param4,param5);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4301 = "_-82z"
 * @identifier _SafeCls_4502 = "_-MO"
 * @identifier _SafeCls_5991 = "_-Ag"
 * @identifier _SafeCls_5992 = "_-D1S"
 * @identifier _SafeStr_8128 = "_-La"
 */
