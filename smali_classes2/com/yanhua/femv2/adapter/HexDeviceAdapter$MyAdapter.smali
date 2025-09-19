.class Lcom/yanhua/femv2/adapter/HexDeviceAdapter$MyAdapter;
.super Landroid/widget/BaseAdapter;
.source "HexDeviceAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/adapter/HexDeviceAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "MyAdapter"
.end annotation


# instance fields
.field private context:Landroid/content/Context;

.field private nodes:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/xml/xml/XMLNode;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lcom/yanhua/femv2/adapter/HexDeviceAdapter;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/adapter/HexDeviceAdapter;Landroid/content/Context;)V
    .locals 0

    .line 144
    iput-object p1, p0, Lcom/yanhua/femv2/adapter/HexDeviceAdapter$MyAdapter;->this$0:Lcom/yanhua/femv2/adapter/HexDeviceAdapter;

    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 137
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/yanhua/femv2/adapter/HexDeviceAdapter$MyAdapter;->nodes:Ljava/util/List;

    .line 145
    iput-object p2, p0, Lcom/yanhua/femv2/adapter/HexDeviceAdapter$MyAdapter;->context:Landroid/content/Context;

    .line 146
    iget-object p1, p0, Lcom/yanhua/femv2/adapter/HexDeviceAdapter$MyAdapter;->nodes:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->clear()V

    .line 147
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/yanhua/femv2/adapter/HexDeviceAdapter$MyAdapter;->nodes:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 151
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/HexDeviceAdapter$MyAdapter;->nodes:Ljava/util/List;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    :goto_0
    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 1

    .line 155
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/HexDeviceAdapter$MyAdapter;->nodes:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    int-to-long v0, p1

    return-wide v0
.end method

.method public declared-synchronized getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 3

    monitor-enter p0

    if-nez p2, :cond_0

    .line 166
    :try_start_0
    new-instance p2, Landroid/widget/TextView;

    iget-object p3, p0, Lcom/yanhua/femv2/adapter/HexDeviceAdapter$MyAdapter;->context:Landroid/content/Context;

    invoke-direct {p2, p3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 167
    new-instance p3, Landroid/widget/AbsListView$LayoutParams;

    const/4 v0, -0x2

    invoke-direct {p3, v0, v0}, Landroid/widget/AbsListView$LayoutParams;-><init>(II)V

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/16 p3, 0x8

    .line 168
    invoke-virtual {p2, p3, p3, p3, p3}, Landroid/widget/TextView;->setPadding(IIII)V

    goto :goto_0

    .line 170
    :cond_0
    check-cast p2, Landroid/widget/TextView;

    .line 172
    :goto_0
    iget-object p3, p0, Lcom/yanhua/femv2/adapter/HexDeviceAdapter$MyAdapter;->nodes:Ljava/util/List;

    invoke-interface {p3, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/xml/xml/XMLNode;

    .line 173
    invoke-virtual {p1}, Lcom/yanhua/femv2/xml/xml/XMLNode;->getValue()Ljava/lang/String;

    move-result-object p1

    .line 174
    new-instance p3, Landroid/text/SpannableString;

    invoke-direct {p3, p1}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    .line 175
    new-instance p1, Landroid/text/style/UnderlineSpan;

    invoke-direct {p1}, Landroid/text/style/UnderlineSpan;-><init>()V

    invoke-interface {p3}, Landroid/text/Spannable;->length()I

    move-result v0

    const/16 v1, 0x21

    const/4 v2, 0x0

    invoke-interface {p3, p1, v2, v0, v1}, Landroid/text/Spannable;->setSpan(Ljava/lang/Object;III)V

    .line 176
    new-instance p1, Landroid/text/style/ForegroundColorSpan;

    const/high16 v0, -0x10000

    invoke-direct {p1, v0}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    invoke-interface {p3}, Landroid/text/Spannable;->length()I

    move-result v0

    invoke-interface {p3, p1, v2, v0, v1}, Landroid/text/Spannable;->setSpan(Ljava/lang/Object;III)V

    .line 177
    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 178
    monitor-exit p0

    return-object p2

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public setData(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/xml/xml/XMLNode;",
            ">;)V"
        }
    .end annotation

    .line 140
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/HexDeviceAdapter$MyAdapter;->nodes:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 141
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/HexDeviceAdapter$MyAdapter;->nodes:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-void
.end method
