package com.sulake.habbo.room.object.visualization.furniture
{
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.room.object.IRoomObjectModel;
   
   public class _SafeCls_6120 extends _SafeCls_6119
   {
      
      protected static const THUMBNAIL_URL_KEY:String = "THUMBNAIL_URL";
      
      public function _SafeCls_6120()
      {
         super();
      }
      
      override protected function getThumbnailURL() : String
      {
         var _loc3_:IRoomObjectModel = object.getModel();
         var _loc2_:_SafeCls_58 = _loc3_.getStringToStringMap("furniture_data");
         var _loc1_:String = _loc3_.getString("session_url_prefix");
         if(_loc1_ == null)
         {
            return null;
         }
         return _loc1_ + _loc2_.getValue("THUMBNAIL_URL");
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_6119 = "_-r7"
 * @identifier _SafeCls_6120 = "_-6u"
 */
