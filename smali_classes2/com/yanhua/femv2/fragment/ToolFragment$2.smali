.class Lcom/yanhua/femv2/fragment/ToolFragment$2;
.super Ljava/lang/Object;
.source "ToolFragment.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/fragment/ToolFragment;->refreshTitle(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/fragment/ToolFragment;

.field final synthetic val$title:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/fragment/ToolFragment;Ljava/lang/String;)V
    .locals 0

    .line 374
    iput-object p1, p0, Lcom/yanhua/femv2/fragment/ToolFragment$2;->this$0:Lcom/yanhua/femv2/fragment/ToolFragment;

    iput-object p2, p0, Lcom/yanhua/femv2/fragment/ToolFragment$2;->val$title:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 378
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/ToolFragment$2;->this$0:Lcom/yanhua/femv2/fragment/ToolFragment;

    invoke-static {v0}, Lcom/yanhua/femv2/fragment/ToolFragment;->access$200(Lcom/yanhua/femv2/fragment/ToolFragment;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/fragment/ToolFragment$2;->val$title:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
