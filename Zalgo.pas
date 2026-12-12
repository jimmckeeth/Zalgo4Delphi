unit Zalgo;

interface

const
  ZalgoCombiningAbove: array of Char = [
  #$030d, #$030e, { ÌŽ } #$0304, { Ì„ } #$0305, { Ì… }
  #$033f, #$0311, { Ì‘ } #$0306, { Ì† } #$0310, { Ì  }
  #$0352, #$0357, { Í— } #$0351, { Í‘ } #$0307, { Ì‡ }
  #$0308, #$030a, { ÌŠ } #$0342, { Í‚ } #$0343, { Ì“ }
  #$0344, #$034a, { ÍŠ } #$034b, { Í‹ } #$034c, { ÍŒ }
  #$0303, #$0302, { Ì‚ } #$030c, { ÌŒ } #$0350, { Í  }
  #$0300, #$0301, { Ì  } #$030b, { Ì‹ } #$030f, { Ì  }
  #$0312, #$0313, { Ì“ } #$0314, { Ì” } #$033d, { Ì½ }
  #$0309, #$0363, { Í£ } #$0364, { Í¤ } #$0365, { Í¥ }
  #$0366, #$0367, { Í§ } #$0368, { Í¨ } #$0369, { Í© }
  #$036a, #$036b, { Í« } #$036c, { Í¬ } #$036d, { Í­ }
  #$036e, #$036f, { Í¯ } #$033e, { Ì¾ } #$035b, { Í› }
  #$0346, #$031a  { Ìš }];
  ZalgoCombiningBelow: array of Char = [
  #$0316, #$0317, { Ì— }  #$0318, { Ì˜ } #$0319, { Ì™ }
  #$031c, #$031d, { Ì  }  #$031e, { Ìž } #$031f, { ÌŸ }
  #$0320, #$0324, { Ì¤ }  #$0325, { Ì¥ } #$0326, { Ì¦ }
  #$0329, #$032a, { Ìª }  #$032b, { Ì« } #$032c, { Ì¬ }
  #$032d, #$032e, { Ì® }  #$032f, { Ì¯ } #$0330, { Ì° }
  #$0331, #$0332, { Ì² }  #$0333, { Ì³ } #$0339, { Ì¹ }
  #$033a, #$033b, { Ì» }  #$033c, { Ì¼ } #$0345, { Í… }
  #$0347, #$0348, { Íˆ }  #$0349, { Í‰ } #$034d, { Í  }
  #$034e, #$0353, { Í“ }  #$0354, { Í” } #$0355, { Í• }
  #$0356, #$0359, { Í™ }  #$035a, { Íš } #$0323  { Ì£ }];
  ZalgoCombiningWithin: array of Char = [
  #$0315, #$031b, #$0340,  #$0341,
  #$0358, #$0321, #$0322,  #$0327,
  #$0328, #$0334, #$0335,  #$0336,
  #$034f, #$035c, #$035d,  #$035e,
  #$035f, #$0360, #$0362,  #$0338,
  #$0337, #$0361, #$0489 ];


/// <summary>
///   Converts text to Zalgo text, adding the same number of random combining
///   marks above, within and below each character.
/// </summary>
/// <param name="InputText">The plain text to convert.</param>
/// <param name="Intensity">
///   Number of marks to add per character in each zone. 0 or less adds none.
/// </param>
/// <returns>The input text with combining marks added.</returns>
function ZalgoText(const InputText: string; Intensity: Integer): string; overload;

/// <summary>
///   Converts text to Zalgo text, with a separate number of random combining
///   marks for each zone. Every mark in the zone is available.
/// </summary>
/// <param name="InputText">The plain text to convert.</param>
/// <param name="IntensityAbove">Marks to add above each character. 0 or less turns the zone off.</param>
/// <param name="IntensityWithin">Marks to add through each character. 0 or less turns the zone off.</param>
/// <param name="IntensityBelow">Marks to add below each character. 0 or less turns the zone off.</param>
/// <returns>The input text with combining marks added.</returns>
function ZalgoText(const InputText: string; IntensityAbove, IntensityWithin, IntensityBelow: Integer): string; overload;

/// <summary>
///   Converts text to Zalgo text, choosing marks for each zone only from the
///   given set and adding a separate number of marks per zone.
/// </summary>
/// <remarks>
///   A zone is turned off when its set is empty or its intensity is 0 or less.
///   The random choice is seeded per character and zone, so changing one zone
///   does not change the marks chosen for the others.
/// </remarks>
/// <param name="InputText">The plain text to convert.</param>
/// <param name="CharsAbove">Combining marks allowed above each character.</param>
/// <param name="IntensityAbove">Marks to add above each character.</param>
/// <param name="CharsWithin">Combining marks allowed through each character.</param>
/// <param name="IntensityWithin">Marks to add through each character.</param>
/// <param name="CharsBelow">Combining marks allowed below each character.</param>
/// <param name="IntensityBelow">Marks to add below each character.</param>
/// <returns>The input text with combining marks added.</returns>
function ZalgoText(const InputText: string;
  const CharsAbove: TArray<Char>; IntensityAbove: Integer;
  const CharsWithin: TArray<Char>; IntensityWithin: Integer;
  const CharsBelow: TArray<Char>; IntensityBelow: Integer): string; overload;


implementation

var
  FSeed: Integer;

function ZalgoText(const InputText: string; Intensity: Integer): string;
begin
  Result := ZalgoText(InputText, Intensity, Intensity, Intensity);
end;


function ZalgoText(const InputText: string; IntensityAbove, IntensityWithin, IntensityBelow: Integer): string;
begin
  Result := ZalgoText(InputText,
    ZalgoCombiningAbove, IntensityAbove,
    ZalgoCombiningWithin, IntensityWithin,
    ZalgoCombiningBelow, IntensityBelow);
end;

function ZalgoText(const InputText: string;
  const CharsAbove: TArray<Char>; IntensityAbove: Integer;
  const CharsWithin: TArray<Char>; IntensityWithin: Integer;
  const CharsBelow: TArray<Char>; IntensityBelow: Integer): string;

  // Seed per character and zone so changing one zone's intensity
  // doesn't reshuffle the marks chosen for the other zones.
  function Marks(const Chars: array of Char; Count, CharIndex, Zone: Integer): string;
  begin
    Result := '';
    if (Count <= 0) or (Length(Chars) = 0) then
      Exit;
    RandSeed := FSeed + CharIndex * 3 + Zone;
    for var j := 1 to Count do
      Result := Result + Chars[Random(Length(Chars))];
  end;

begin
  Result := InputText + ' ';
  var Offset := 0;

  for var i := 1 to Length(Result) do
  begin
    var CharsToAdd :=
      Marks(CharsAbove, IntensityAbove, i, 0) +
      Marks(CharsBelow, IntensityBelow, i, 1) +
      Marks(CharsWithin, IntensityWithin, i, 2);

    Insert(CharsToAdd, Result, i + Offset);
    Inc(Offset, Length(CharsToAdd));  // Adjust offset for each insertion
  end;
end;

end.
