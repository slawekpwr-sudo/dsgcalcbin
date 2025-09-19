.class Lcom/yanhua/femv2/activity/LearnDetailActivity$3;
.super Ljava/lang/Object;
.source "LearnDetailActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/LearnDetailActivity;->init()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/LearnDetailActivity;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/LearnDetailActivity;)V
    .locals 0

    .line 170
    iput-object p1, p0, Lcom/yanhua/femv2/activity/LearnDetailActivity$3;->this$0:Lcom/yanhua/femv2/activity/LearnDetailActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 173
    iget-object p1, p0, Lcom/yanhua/femv2/activity/LearnDetailActivity$3;->this$0:Lcom/yanhua/femv2/activity/LearnDetailActivity;

    invoke-virtual {p1}, Lcom/yanhua/femv2/activity/LearnDetailActivity;->finish()V

    return-void
.end method
