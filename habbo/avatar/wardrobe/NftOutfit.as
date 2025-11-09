package com.sulake.habbo.avatar.wardrobe
{
   import com.sulake.habbo.avatar.HabboAvatarEditor;
   
   public class NftOutfit extends Outfit
   {
      
      public static const _SafeStr_10482:String = "habbo:avatar";
      
      public static const _SafeStr_10665:String = "habbo:clothes";
      
      public static const collectionGenesis:String = "habbo:avatar_genesis";
      
      private var _SafeStr_2485:String;
      
      private var _SafeStr_3730:String;
      
      private var _contractKey:String;
      
      public function NftOutfit(param1:HabboAvatarEditor, param2:String, param3:String, param4:String, param5:String, param6:String)
      {
         super(param1,param3,param4);
         this._SafeStr_2485 = param2;
         this._SafeStr_3730 = param5;
         this._contractKey = param6;
         initNftColors();
      }
      
      public function get id() : String
      {
         return _SafeStr_2485;
      }
      
      public function get tokenId() : String
      {
         return _SafeStr_3730;
      }
      
      public function get contractKey() : String
      {
         return _contractKey;
      }
      
      private function initNftColors() : void
      {
         switch(_contractKey)
         {
            case "habbo:avatar":
               super.view.setColors(4294928384,4294936611,-1,-1);
               break;
            case "habbo:clothes":
               super.view.setColors(4288715443,4289965509,-1,-1);
               break;
            case "habbo:avatar_genesis":
               super.view.setColors(4280129447,4282165689,4287901875,4289219523);
               break;
            default:
               super.view.setColors(4294967295,4294967295,-1,-1);
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2485 = "_-O1N"
 * @identifier _SafeStr_3730 = "_-8I"
 * @identifier _SafeStr_10482 = "_-58"
 * @identifier _SafeStr_10665 = "_-y10"
 */
