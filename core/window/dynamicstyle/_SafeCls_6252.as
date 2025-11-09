package com.sulake.core.window.dynamicstyle
{
   import flash.utils.Dictionary;
   
   public class _SafeCls_6252
   {
      
      private static var _styles:Dictionary;
      
      public function _SafeCls_6252()
      {
         super();
      }
      
      public static function getStyle(param1:String) : DynamicStyle
      {
         if(!_styles)
         {
            fillStyleTable();
         }
         if(param1 in _styles)
         {
            return _styles[param1];
         }
         return new DynamicStyle();
      }
      
      private static function fillStyleTable() : void
      {
         _styles = new Dictionary();
         var _loc1_:DynamicStyle = new DynamicStyle("lifted_hover");
         _loc1_.defaultStyles = {};
         _loc1_.pressedSyles = {
            "offsetX":1,
            "colorTransform":[1,0.7,0.7,0.7,0,0,0,0]
         };
         _loc1_._SafeStr_7761 = {
            "offsetY":-1,
            "offsetX":-1
         };
         var _loc6_:DynamicStyle = new DynamicStyle();
         _loc6_.defaultStyles = {
            "etchingColor":1207959552,
            "etchingPoint":[1,1]
         };
         _loc6_._SafeStr_7761 = {
            "etchingColor":2147483648,
            "etchingPoint":[2,2]
         };
         _loc6_.pressedSyles = {
            "etchingColor":1207959552,
            "etchingPoint":[-1,-1]
         };
         _loc1_._SafeStr_7927["#icon"] = _loc6_;
         var _loc3_:DynamicStyle = new DynamicStyle("brightness_and_shadow_under");
         _loc3_.defaultStyles = {};
         var _loc7_:DynamicStyle = new DynamicStyle();
         _loc7_.defaultStyles = {
            "etchingColor":1207959552,
            "etchingPoint":[0,1]
         };
         _loc7_.pressedSyles = {
            "etchingColor":2147483648,
            "etchingPoint":[0,-1],
            "offsetY":-1,
            "colorTransform":[0.7,0.7,0.7,1,0,0,0,0]
         };
         _loc7_._SafeStr_7761 = {
            "etchingColor":1207959552,
            "etchingPoint":[0,1],
            "colorTransform":[1,1,1,1,77,77,77,0]
         };
         _loc3_._SafeStr_7927["#icon"] = _loc7_;
         var _loc4_:DynamicStyle = new DynamicStyle();
         _loc4_.defaultStyles = {
            "etchingColor":1207959552,
            "etchingPoint":[0,1]
         };
         _loc4_.pressedSyles = {
            "etchingColor":2147483648,
            "etchingPoint":[0,0],
            "colorTransform":[0.9,0.9,0.9,1,0,0,0,0]
         };
         _loc4_._SafeStr_7761 = {
            "etchingColor":1207959552,
            "etchingPoint":[0,1],
            "colorTransform":[1,1,1,1,77,77,77,0]
         };
         _loc4_._SafeStr_9207 = {"colorTransform":[0.5,0.5,0.5,0.7,0,0,0,0]};
         _loc3_._SafeStr_7927["#bg"] = _loc4_;
         var _loc2_:DynamicStyle = new DynamicStyle("brightness_and_shadow_under_gentle");
         _loc2_.defaultStyles = {};
         var _loc5_:DynamicStyle = new DynamicStyle();
         _loc5_.defaultStyles = {
            "etchingColor":1207959552,
            "etchingPoint":[0,1]
         };
         _loc5_.pressedSyles = {
            "etchingColor":2147483648,
            "etchingPoint":[0,-1],
            "offsetY":-1,
            "colorTransform":[0.8,0.8,0.8,1,0,0,0,0]
         };
         _loc5_._SafeStr_7761 = {
            "etchingColor":1207959552,
            "etchingPoint":[0,1],
            "colorTransform":[1.1,1.1,1.1,1,30,30,30,0]
         };
         _loc2_._SafeStr_7927["#icon"] = _loc5_;
         _styles["lifted_hover"] = _loc1_;
         _styles["brightness_and_shadow_under"] = _loc3_;
         _styles["brightness_and_shadow_under_gentle"] = _loc2_;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_6252 = "_-822"
 * @identifier _SafeStr_7761 = "_-I2f"
 * @identifier _SafeStr_7927 = "_-E7"
 * @identifier _SafeStr_9207 = "_-H1V"
 */
