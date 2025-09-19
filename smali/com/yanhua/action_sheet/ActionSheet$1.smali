.class Lcom/yanhua/action_sheet/ActionSheet$1;
.super Ljava/lang/Object;
.source "ActionSheet.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/action_sheet/ActionSheet;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/action_sheet/ActionSheet;


# direct methods
.method constructor <init>(Lcom/yanhua/action_sheet/ActionSheet;)V
    .locals 0

    .line 65
    iput-object p1, p0, Lcom/yanhua/action_sheet/ActionSheet$1;->this$0:Lcom/yanhua/action_sheet/ActionSheet;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 68
    iget-object p1, p0, Lcom/yanhua/action_sheet/ActionSheet$1;->this$0:Lcom/yanhua/action_sheet/ActionSheet;

    invoke-virtual {p1}, Lcom/yanhua/action_sheet/ActionSheet;->dismiss()V

    return-void
.end method
