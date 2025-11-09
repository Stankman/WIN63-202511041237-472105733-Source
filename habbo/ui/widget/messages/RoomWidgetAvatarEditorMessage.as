package com.sulake.habbo.ui.widget.messages
{
   import com.sulake.core.window._SafeCls_5986;
   
   public class RoomWidgetAvatarEditorMessage extends RoomWidgetMessage
   {
      
      public static const _SafeStr_10395:String = "RWCM_OPEN_AVATAR_EDITOR";
      
      public static const WIDGET_MESSAGE_GET_WARDROBE:String = "RWCM_GET_WARDROBE";
      
      public static const _SafeStr_10976:String = "RWAEM_AVATAR_EDITOR_VIEW_DISPOSED";
      
      private var _context:_SafeCls_5986;
      
      public function RoomWidgetAvatarEditorMessage(param1:String, param2:_SafeCls_5986 = null)
      {
         super(param1);
         _context = param2;
      }
      
      public function get context() : _SafeCls_5986
      {
         return _context;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeStr_10395 = "_-w14"
 * @identifier _SafeStr_10976 = "_-O1S"
 */
