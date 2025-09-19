.class Lcom/yanhua/femv2/adapter/CountryZoneAdapter$SectionInfo;
.super Ljava/lang/Object;
.source "CountryZoneAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/adapter/CountryZoneAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "SectionInfo"
.end annotation


# instance fields
.field secLen:I

.field secTitle:Ljava/lang/String;

.field section:I

.field startIndex:I

.field final synthetic this$0:Lcom/yanhua/femv2/adapter/CountryZoneAdapter;


# direct methods
.method public constructor <init>(Lcom/yanhua/femv2/adapter/CountryZoneAdapter;Ljava/lang/String;III)V
    .locals 0

    .line 160
    iput-object p1, p0, Lcom/yanhua/femv2/adapter/CountryZoneAdapter$SectionInfo;->this$0:Lcom/yanhua/femv2/adapter/CountryZoneAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 161
    iput-object p2, p0, Lcom/yanhua/femv2/adapter/CountryZoneAdapter$SectionInfo;->secTitle:Ljava/lang/String;

    .line 162
    iput p3, p0, Lcom/yanhua/femv2/adapter/CountryZoneAdapter$SectionInfo;->startIndex:I

    .line 163
    iput p4, p0, Lcom/yanhua/femv2/adapter/CountryZoneAdapter$SectionInfo;->secLen:I

    .line 164
    iput p5, p0, Lcom/yanhua/femv2/adapter/CountryZoneAdapter$SectionInfo;->section:I

    return-void
.end method


# virtual methods
.method public getSecLen()I
    .locals 1

    .line 176
    iget v0, p0, Lcom/yanhua/femv2/adapter/CountryZoneAdapter$SectionInfo;->secLen:I

    return v0
.end method

.method public getSecTitle()Ljava/lang/String;
    .locals 1

    .line 168
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/CountryZoneAdapter$SectionInfo;->secTitle:Ljava/lang/String;

    return-object v0
.end method

.method public getSection()I
    .locals 1

    .line 180
    iget v0, p0, Lcom/yanhua/femv2/adapter/CountryZoneAdapter$SectionInfo;->section:I

    return v0
.end method

.method public getStartIndex()I
    .locals 1

    .line 172
    iget v0, p0, Lcom/yanhua/femv2/adapter/CountryZoneAdapter$SectionInfo;->startIndex:I

    return v0
.end method
