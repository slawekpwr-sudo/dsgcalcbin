.class Lcom/yanhua/femv2/activity/ShopActivity$2;
.super Ljava/lang/Object;
.source "ShopActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/ShopActivity;->init()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/ShopActivity;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/ShopActivity;)V
    .locals 0

    .line 240
    iput-object p1, p0, Lcom/yanhua/femv2/activity/ShopActivity$2;->this$0:Lcom/yanhua/femv2/activity/ShopActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 243
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ShopActivity$2;->this$0:Lcom/yanhua/femv2/activity/ShopActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/ShopActivity;->access$100(Lcom/yanhua/femv2/activity/ShopActivity;)Lwendu/dsbridge/DWebView;

    move-result-object p1

    iget-object v0, p0, Lcom/yanhua/femv2/activity/ShopActivity$2;->this$0:Lcom/yanhua/femv2/activity/ShopActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/ShopActivity;->access$000(Lcom/yanhua/femv2/activity/ShopActivity;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lwendu/dsbridge/DWebView;->loadUrl(Ljava/lang/String;)V

    return-void
.end method
