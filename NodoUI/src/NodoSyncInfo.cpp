#include "NodoSyncInfo.h"

NodoSyncInfo::NodoSyncInfo(NodoSystemStatusParser *systemStatusParser) {
    m_statusParser = systemStatusParser;
    connect(m_statusParser, SIGNAL(systemStatusReady()), this, SLOT(updateSyncStatus()));
}

void NodoSyncInfo::updateSyncStatus(void)
{
    if(!m_statusParser->isResponseValid())
    {
        m_syncPercentage = -2;
        emit syncStatusReady();

        return;
    }

    m_height = m_statusParser->getIntValueFromKey("height");
    m_targetHeight = m_statusParser->getIntValueFromKey("target_height");
    m_synced = m_statusParser->getBoolValueFromKey("synchronized");

    if(m_targetHeight > 0)
    {
        m_syncPercentage = (int)(((double)m_height/(double)m_targetHeight)*100);
    }
    else
    {
        m_syncPercentage = -1;
    }

    if(m_synced)
    {
        m_syncPercentage = 100;
    }

    if(100 == m_syncPercentage)
    {
        emit syncDone();
    }

    emit syncStatusReady();
}

int NodoSyncInfo::getSyncPercentage(void)
{
    if(!m_synced)
    {
        if(m_targetHeight == 0)
        {
            return 100;
        }
    }

    return m_syncPercentage;
}
