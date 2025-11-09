package com.sulake.habbo.room.object.visualization.avatar
{
   import com.sulake.core.assets.IAsset;
   import com.sulake.habbo.avatar._SafeCls_4301;
   import com.sulake.habbo.avatar._SafeCls_5991;
   import com.sulake.habbo.avatar._SafeCls_5992;
   import com.sulake.habbo.avatar._SafeCls_4502;
   import com.sulake.room.object.visualization.IRoomObjectVisualizationData;
   
   public class AvatarVisualizationData implements IRoomObjectVisualizationData
   {
      
      private var _avatarRenderer:_SafeCls_4301 = null;
      
      public function AvatarVisualizationData()
      {
         super();
      }
      
      public function get avatarRenderer() : _SafeCls_4301
      {
         return _avatarRenderer;
      }
      
      public function set avatarRenderer(param1:_SafeCls_4301) : void
      {
         _avatarRenderer = param1;
      }
      
      public function initialize(param1:XML) : Boolean
      {
         return true;
      }
      
      public function dispose() : void
      {
         _avatarRenderer = null;
      }
      
      public function getAvatar(param1:String, param2:Number, param3:String = null, param4:_SafeCls_4502 = null, param5:_SafeCls_5992 = null) : _SafeCls_5991
      {
         var _loc6_:_SafeCls_5991 = null;
         if(_avatarRenderer != null)
         {
            _loc6_ = null;
            if(param2 > 48)
            {
               _loc6_ = _avatarRenderer.createAvatarImage(param1,"h",param3,param4,param5);
            }
            else
            {
               _loc6_ = _avatarRenderer.createAvatarImage(param1,"h_50",param3,param4,param5);
            }
            return _loc6_;
         }
         return null;
      }
      
      public function getLayerCount(param1:String) : Number
      {
         return 0;
      }
      
      public function getAvatarRendererAsset(param1:String) : IAsset
      {
         if(_avatarRenderer == null)
         {
            return null;
         }
         return _avatarRenderer.assets.getAssetByName(param1);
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
 */
