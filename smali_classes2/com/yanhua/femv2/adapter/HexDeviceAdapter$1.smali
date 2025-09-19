.class Lcom/yanhua/femv2/adapter/HexDeviceAdapter$1;
.super Ljava/lang/Object;
.source "HexDeviceAdapter.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/adapter/HexDeviceAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/adapter/HexDeviceAdapter;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/adapter/HexDeviceAdapter;)V
    .locals 0

    .line 107
    iput-object p1, p0, Lcom/yanhua/femv2/adapter/HexDeviceAdapter$1;->this$0:Lcom/yanhua/femv2/adapter/HexDeviceAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 110
    invoke-virtual {p1}, Landroid/widget/AdapterView;->getAdapter()Landroid/widget/Adapter;

    move-result-object p1

    invoke-interface {p1, p3}, Landroid/widget/Adapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/xml/xml/XMLNode;

    .line 111
    invoke-virtual {p1}, Lcom/yanhua/femv2/xml/xml/XMLNode;->getValue()Ljava/lang/String;

    move-result-object p2

    .line 112
    invoke-virtual {p1}, Lcom/yanhua/femv2/xml/xml/XMLNode;->getChild()Ljava/util/ArrayList;

    move-result-object p1

    const/4 p3, 0x0

    invoke-virtual {p1, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/xml/xml/XMLNode;

    invoke-virtual {p1}, Lcom/yanhua/femv2/xml/xml/XMLNode;->getValue()Ljava/lang/String;

    move-result-object p1

    .line 113
    iget-object p3, p0, Lcom/yanhua/femv2/adapter/HexDeviceAdapter$1;->this$0:Lcom/yanhua/femv2/adapter/HexDeviceAdapter;

    invoke-static {p3}, Lcom/yanhua/femv2/adapter/HexDeviceAdapter;->access$000(Lcom/yanhua/femv2/adapter/HexDeviceAdapter;)Lcom/yanhua/femv2/presenter/HexPresenter;

    move-result-object p3

    invoke-virtual {p3, p1, p2}, Lcom/yanhua/femv2/presenter/HexPresenter;->showHelp(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
