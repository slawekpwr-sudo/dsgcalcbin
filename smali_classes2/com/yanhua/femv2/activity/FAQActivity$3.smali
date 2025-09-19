.class Lcom/yanhua/femv2/activity/FAQActivity$3;
.super Ljava/lang/Object;
.source "FAQActivity.java"

# interfaces
.implements Lcn/carbs/android/segmentcontrolview/library/SegmentControlView$OnSegmentChangedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/FAQActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/FAQActivity;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/FAQActivity;)V
    .locals 0

    .line 77
    iput-object p1, p0, Lcom/yanhua/femv2/activity/FAQActivity$3;->this$0:Lcom/yanhua/femv2/activity/FAQActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSegmentChanged(I)V
    .locals 1

    .line 80
    iget-object v0, p0, Lcom/yanhua/femv2/activity/FAQActivity$3;->this$0:Lcom/yanhua/femv2/activity/FAQActivity;

    invoke-static {v0, p1}, Lcom/yanhua/femv2/activity/FAQActivity;->access$102(Lcom/yanhua/femv2/activity/FAQActivity;I)I

    .line 81
    iget-object p1, p0, Lcom/yanhua/femv2/activity/FAQActivity$3;->this$0:Lcom/yanhua/femv2/activity/FAQActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/FAQActivity;->access$200(Lcom/yanhua/femv2/activity/FAQActivity;)Lcom/yanhua/femv2/adapter/FaqAdapter;

    move-result-object p1

    iget-object v0, p0, Lcom/yanhua/femv2/activity/FAQActivity$3;->this$0:Lcom/yanhua/femv2/activity/FAQActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/FAQActivity;->access$000(Lcom/yanhua/femv2/activity/FAQActivity;)Lorg/json/JSONArray;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/adapter/FaqAdapter;->setItemTitles(Lorg/json/JSONArray;)V

    .line 82
    iget-object p1, p0, Lcom/yanhua/femv2/activity/FAQActivity$3;->this$0:Lcom/yanhua/femv2/activity/FAQActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/FAQActivity;->access$200(Lcom/yanhua/femv2/activity/FAQActivity;)Lcom/yanhua/femv2/adapter/FaqAdapter;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/adapter/FaqAdapter;->notifyDataSetChanged()V

    return-void
.end method
