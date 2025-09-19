.class public Lcom/thoughtworks/xstream/converters/extended/ISO8601DateConverter;
.super Lcom/thoughtworks/xstream/converters/basic/AbstractSingleValueConverter;
.source "ISO8601DateConverter.java"


# instance fields
.field private final converter:Lcom/thoughtworks/xstream/converters/extended/ISO8601GregorianCalendarConverter;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 28
    invoke-direct {p0}, Lcom/thoughtworks/xstream/converters/basic/AbstractSingleValueConverter;-><init>()V

    .line 29
    new-instance v0, Lcom/thoughtworks/xstream/converters/extended/ISO8601GregorianCalendarConverter;

    invoke-direct {v0}, Lcom/thoughtworks/xstream/converters/extended/ISO8601GregorianCalendarConverter;-><init>()V

    iput-object v0, p0, Lcom/thoughtworks/xstream/converters/extended/ISO8601DateConverter;->converter:Lcom/thoughtworks/xstream/converters/extended/ISO8601GregorianCalendarConverter;

    return-void
.end method


# virtual methods
.method public canConvert(Ljava/lang/Class;)Z
    .locals 1

    .line 32
    const-class v0, Ljava/util/Date;

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/thoughtworks/xstream/converters/extended/ISO8601DateConverter;->converter:Lcom/thoughtworks/xstream/converters/extended/ISO8601GregorianCalendarConverter;

    const-class v0, Ljava/util/GregorianCalendar;

    invoke-virtual {p1, v0}, Lcom/thoughtworks/xstream/converters/extended/ISO8601GregorianCalendarConverter;->canConvert(Ljava/lang/Class;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public fromString(Ljava/lang/String;)Ljava/lang/Object;
    .locals 1

    .line 36
    iget-object v0, p0, Lcom/thoughtworks/xstream/converters/extended/ISO8601DateConverter;->converter:Lcom/thoughtworks/xstream/converters/extended/ISO8601GregorianCalendarConverter;

    invoke-virtual {v0, p1}, Lcom/thoughtworks/xstream/converters/extended/ISO8601GregorianCalendarConverter;->fromString(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Calendar;

    invoke-virtual {p1}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object p1

    return-object p1
.end method

.method public toString(Ljava/lang/Object;)Ljava/lang/String;
    .locals 1

    .line 40
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 41
    check-cast p1, Ljava/util/Date;

    invoke-virtual {v0, p1}, Ljava/util/Calendar;->setTime(Ljava/util/Date;)V

    .line 42
    iget-object p1, p0, Lcom/thoughtworks/xstream/converters/extended/ISO8601DateConverter;->converter:Lcom/thoughtworks/xstream/converters/extended/ISO8601GregorianCalendarConverter;

    invoke-virtual {p1, v0}, Lcom/thoughtworks/xstream/converters/extended/ISO8601GregorianCalendarConverter;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
