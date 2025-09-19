.class Lio/rong/imkit/plugin/PluginAdapter$PluginItemAdapter$1;
.super Ljava/lang/Object;
.source "PluginAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imkit/plugin/PluginAdapter$PluginItemAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lio/rong/imkit/plugin/PluginAdapter$PluginItemAdapter;

.field final synthetic val$position:I


# direct methods
.method constructor <init>(Lio/rong/imkit/plugin/PluginAdapter$PluginItemAdapter;I)V
    .locals 0

    .line 255
    iput-object p1, p0, Lio/rong/imkit/plugin/PluginAdapter$PluginItemAdapter$1;->this$1:Lio/rong/imkit/plugin/PluginAdapter$PluginItemAdapter;

    iput p2, p0, Lio/rong/imkit/plugin/PluginAdapter$PluginItemAdapter$1;->val$position:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 258
    iget-object p1, p0, Lio/rong/imkit/plugin/PluginAdapter$PluginItemAdapter$1;->this$1:Lio/rong/imkit/plugin/PluginAdapter$PluginItemAdapter;

    iget-object p1, p1, Lio/rong/imkit/plugin/PluginAdapter$PluginItemAdapter;->this$0:Lio/rong/imkit/plugin/PluginAdapter;

    invoke-static {p1}, Lio/rong/imkit/plugin/PluginAdapter;->access$400(Lio/rong/imkit/plugin/PluginAdapter;)Ljava/util/List;

    move-result-object p1

    iget-object v0, p0, Lio/rong/imkit/plugin/PluginAdapter$PluginItemAdapter$1;->this$1:Lio/rong/imkit/plugin/PluginAdapter$PluginItemAdapter;

    iget-object v0, v0, Lio/rong/imkit/plugin/PluginAdapter$PluginItemAdapter;->this$0:Lio/rong/imkit/plugin/PluginAdapter;

    invoke-static {v0}, Lio/rong/imkit/plugin/PluginAdapter;->access$000(Lio/rong/imkit/plugin/PluginAdapter;)I

    move-result v0

    iget-object v1, p0, Lio/rong/imkit/plugin/PluginAdapter$PluginItemAdapter$1;->this$1:Lio/rong/imkit/plugin/PluginAdapter$PluginItemAdapter;

    iget-object v1, v1, Lio/rong/imkit/plugin/PluginAdapter$PluginItemAdapter;->this$0:Lio/rong/imkit/plugin/PluginAdapter;

    invoke-static {v1}, Lio/rong/imkit/plugin/PluginAdapter;->access$300(Lio/rong/imkit/plugin/PluginAdapter;)I

    move-result v1

    mul-int v0, v0, v1

    iget v1, p0, Lio/rong/imkit/plugin/PluginAdapter$PluginItemAdapter$1;->val$position:I

    add-int/2addr v0, v1

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/rong/imkit/plugin/IPluginModule;

    .line 259
    iget-object v0, p0, Lio/rong/imkit/plugin/PluginAdapter$PluginItemAdapter$1;->this$1:Lio/rong/imkit/plugin/PluginAdapter$PluginItemAdapter;

    iget-object v0, v0, Lio/rong/imkit/plugin/PluginAdapter$PluginItemAdapter;->this$0:Lio/rong/imkit/plugin/PluginAdapter;

    invoke-static {v0}, Lio/rong/imkit/plugin/PluginAdapter;->access$500(Lio/rong/imkit/plugin/PluginAdapter;)Lio/rong/imkit/plugin/IPluginClickListener;

    move-result-object v0

    iget-object v1, p0, Lio/rong/imkit/plugin/PluginAdapter$PluginItemAdapter$1;->this$1:Lio/rong/imkit/plugin/PluginAdapter$PluginItemAdapter;

    iget-object v1, v1, Lio/rong/imkit/plugin/PluginAdapter$PluginItemAdapter;->this$0:Lio/rong/imkit/plugin/PluginAdapter;

    invoke-static {v1}, Lio/rong/imkit/plugin/PluginAdapter;->access$000(Lio/rong/imkit/plugin/PluginAdapter;)I

    move-result v1

    iget-object v2, p0, Lio/rong/imkit/plugin/PluginAdapter$PluginItemAdapter$1;->this$1:Lio/rong/imkit/plugin/PluginAdapter$PluginItemAdapter;

    iget-object v2, v2, Lio/rong/imkit/plugin/PluginAdapter$PluginItemAdapter;->this$0:Lio/rong/imkit/plugin/PluginAdapter;

    invoke-static {v2}, Lio/rong/imkit/plugin/PluginAdapter;->access$300(Lio/rong/imkit/plugin/PluginAdapter;)I

    move-result v2

    mul-int v1, v1, v2

    iget v2, p0, Lio/rong/imkit/plugin/PluginAdapter$PluginItemAdapter$1;->val$position:I

    add-int/2addr v1, v2

    invoke-interface {v0, p1, v1}, Lio/rong/imkit/plugin/IPluginClickListener;->onClick(Lio/rong/imkit/plugin/IPluginModule;I)V

    return-void
.end method
