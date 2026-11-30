using System.Collections.Generic;
using AndroidDebloater.App.ViewModels;
using Avalonia.Controls;
using Avalonia.Interactivity;

namespace AndroidDebloater.App.Views;

public partial class MainWindow : Window
{
    public MainWindow()
    {
        InitializeComponent();
    }

    /// <summary>
    /// Sammelaktion: baut das Menü aus den Aktionen, die für mindestens eines der
    /// markierten Pakete gerade möglich sind, und öffnet es am Knopf. Die Auswahl
    /// übergibt die Aktion an das ViewModel, das den Sammelplan aufstellt (M12).
    /// </summary>
    private void OnBatchActionClick(object? sender, RoutedEventArgs e)
    {
        if (DataContext is not MainViewModel viewModel || sender is not Control target)
        {
            return;
        }

        var options = viewModel.GetBatchActionOptions();
        if (options.Count == 0)
        {
            return;
        }

        var items = new List<MenuItem>(options.Count);
        foreach (var plan in options)
        {
            var action = plan.Action;
            var item = new MenuItem { Header = plan.Label };
            item.Click += (_, _) => viewModel.ActBatchCommand.Execute(action);
            items.Add(item);
        }

        var menu = new ContextMenu { ItemsSource = items, PlacementTarget = target };
        menu.Open(target);
    }
}
