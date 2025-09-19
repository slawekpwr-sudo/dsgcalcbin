.class Lcom/yanhua/femv2/activity/RongContactListActivity$3;
.super Ljava/lang/Object;
.source "RongContactListActivity.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/RongContactListActivity;->resortContactInfoByName(Ljava/util/List;)Ljava/util/List;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/yanhua/femv2/model/tech/ContactInfo;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/RongContactListActivity;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/RongContactListActivity;)V
    .locals 0

    .line 295
    iput-object p1, p0, Lcom/yanhua/femv2/activity/RongContactListActivity$3;->this$0:Lcom/yanhua/femv2/activity/RongContactListActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/yanhua/femv2/model/tech/ContactInfo;Lcom/yanhua/femv2/model/tech/ContactInfo;)I
    .locals 0

    .line 298
    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/ContactInfo;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2}, Lcom/yanhua/femv2/model/tech/ContactInfo;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 295
    check-cast p1, Lcom/yanhua/femv2/model/tech/ContactInfo;

    check-cast p2, Lcom/yanhua/femv2/model/tech/ContactInfo;

    invoke-virtual {p0, p1, p2}, Lcom/yanhua/femv2/activity/RongContactListActivity$3;->compare(Lcom/yanhua/femv2/model/tech/ContactInfo;Lcom/yanhua/femv2/model/tech/ContactInfo;)I

    move-result p1

    return p1
.end method
