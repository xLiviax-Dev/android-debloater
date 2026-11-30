using System.Collections;
using System.Globalization;
using System.Linq;
using System.Resources;
using AndroidDebloater.Core.Localization;
using AndroidDebloater.Core.Models;
using AndroidDebloater.Core.Services;

namespace AndroidDebloater.Tests;

public class LocalizationTests
{
    private static readonly ResourceManager Resources =
        new("AndroidDebloater.Core.Localization.Strings", typeof(Strings).Assembly);

    [Fact]
    public void AppTitle_IsResolvedFromResource()
    {
        Assert.Equal("Android Debloater", Strings.AppTitle);
    }

    [Fact]
    public void ShellStrings_AreResolvedFromResource()
    {
        Assert.NotEqual(nameof(Strings.ShellHint), Strings.ShellHint);
        Assert.NotEqual(nameof(Strings.StatusReady), Strings.StatusReady);
    }

    [Fact]
    public void GermanStrings_AreResolvedFromSatellite()
    {
        var german = new CultureInfo("de");

        Assert.Equal("Entfernt", Resources.GetString(nameof(Strings.StatusRemoved), german));
        Assert.Equal("Einstellungen", Resources.GetString(nameof(Strings.SettingsTitle), german));
        Assert.Equal("Deaktivieren", Resources.GetString(nameof(Strings.ActionDisable), german));
    }

    [Fact]
    public void EnglishStrings_AreResolvedFromNeutral()
    {
        var neutral = CultureInfo.InvariantCulture;

        Assert.Equal("Removed", Resources.GetString(nameof(Strings.StatusRemoved), neutral));
        Assert.Equal("Settings", Resources.GetString(nameof(Strings.SettingsTitle), neutral));
    }

    [Fact]
    public void GermanAndEnglish_HaveTheSameKeys()
    {
        // Jeder Text muss in beiden Sprachen vorhanden sein - so faellt eine
        // Luecke beim Uebersetzen sofort auf.
        var neutral = KeysFor(CultureInfo.InvariantCulture);
        var german = KeysFor(new CultureInfo("de"));

        Assert.Equal(neutral.OrderBy(key => key), german.OrderBy(key => key));
    }

    private static string[] KeysFor(CultureInfo culture)
    {
        var set = Resources.GetResourceSet(culture, createIfNotExists: true, tryParents: true);
        Assert.NotNull(set);
        return set.Cast<DictionaryEntry>().Select(entry => (string)entry.Key).ToArray();
    }
}
